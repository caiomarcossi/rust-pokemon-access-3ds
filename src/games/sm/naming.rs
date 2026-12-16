//! Automatic Ultra map names from the player's ROM: model species, interaction text and exits.
//!
//! Field model file N is move-model code N. Its pmNNNN tag is resolved through the battle
//! model table, not assumed to be a national number (Ultra's later species use different tags).
//! An object's code selects a case of its zone's ZS script. Only constant message calls through
//! the verified message wrapper supply its label; cutscenes and ambiguous callbacks are left out.
//! Player names retain priority through `core::names::Names::use_game`.

use std::collections::{HashMap, HashSet, VecDeque};

use indexmap::IndexMap;

use crate::core::binary::u16;
use crate::core::rom::{Rom, lz11_limit, pack, unpacked};
use crate::core::words::{current, own};
use crate::games::common::field::things::{FURNITURE_SOURCE, WARP_SOURCE, place_source};
use crate::games::common::garc::{garc_spans, message_lines, plain};
use crate::games::common::pawn::{
    self, CALL, CASETBL, JUMP, PUSH_P_C, RET, RETN, SWITCH, SYSREQ_N,
};
use crate::games::common::species_tags::{MODEL_NAMES, SPECIES_TAG};
use crate::games::sm::field::reader::CELL;
use crate::games::sm::field::zones::{self, SunZones};
use crate::games::sm::rom::text::SunText;
use crate::py::{self, Error, Result};

const FIELD_MODELS: &str = "a/2/0/0";
const BATTLE_MODELS: &str = "a/0/9/4";
const SPECIES: i64 = 55;
const TRAINER_NAMES: i64 = 105;
const TRAINER_CLASSES: i64 = 106;
const TRAINER_DATA: &str = "a/1/0/6";
const BATTLE_FILES: i64 = 9;
// Hashed native identifier in Ultra's AMX native table, measured from the ROM's message wrapper.
const SHOW_MESSAGE: i64 = 0xFD1CF919;
const PUSH_STACK: i64 = 190;

#[derive(Default)]
pub struct AutomaticNames {
    pub sprites: IndexMap<i64, String>,
    pub places: IndexMap<(i64, i64), String>,
    pub door_names: usize,
    pub native_names: usize,
}

impl AutomaticNames {
    pub fn load(rom: &Rom, language: &str, zones: Option<&SunZones>) -> Result<Self> {
        if ![super::ULTRA_SUN, super::ULTRA_MOON].contains(&rom.title_id) {
            return Ok(Self::default());
        }
        let text = SunText::load(rom, language)?;
        let mut sprites = pokemon_names(rom, &text.lines(SPECIES))?;
        if let Some(zones) = zones {
            for (model, name) in trainer_names(
                rom,
                zones,
                &text.lines(TRAINER_NAMES),
                &text.lines(TRAINER_CLASSES),
            )? {
                sprites.entry(model).or_insert(name);
            }
        }
        let mut out = Self {
            sprites,
            ..Self::default()
        };
        if let Some(zones) = zones {
            out.interactions(rom, language, zones)?;
        }
        Ok(out)
    }

    fn interactions(&mut self, rom: &Rom, language: &str, zones: &SunZones) -> Result<()> {
        let Some((_, text_archive)) = crate::games::sm::rom::text::TEXT_ARCHIVES
            .iter()
            .find(|(lang, _)| *lang == language)
        else {
            return Ok(());
        };
        let story_archive = text_archive.replace("/3/", "/4/");
        let (story_start, story_spans) = garc_spans(rom, &story_archive)?;
        let (event_start, event_spans) = garc_spans(rom, zones::events(rom))?;
        let rooms = current().prefixed("ultra-zone-");
        let mut proposed: HashMap<(i64, i64), HashSet<String>> = HashMap::new();
        let mut exit_fallbacks: HashMap<(i64, i64), String> = HashMap::new();
        let mut by_native: HashMap<(i64, i64), Vec<((i64, i64), Option<String>)>> = HashMap::new();
        for (&area, records) in &zones.areas {
            // The eighth area file is ZS, one Pawn script per zone in the events' part order.
            let index = area * zones::AREA_FILES + 7;
            let scripts = (|| -> Result<Vec<Vec<u8>>> {
                let Some(&(begin, end)) = event_spans.get(index as usize) else {
                    return Ok(Vec::new());
                };
                let bytes = unpacked(&rom.read_part(
                    zones::events(rom),
                    event_start + begin,
                    end - begin,
                )?)?;
                pack(&bytes, b"ZS")
            })();
            let scripts = scripts.unwrap_or_default();
            for (part, warps) in records.warps.iter().enumerate() {
                let Some(zone) = warps.first().and_then(|r| r.zone) else {
                    continue;
                };
                for warp in warps {
                    let Some(to) = warp.leads_to else {
                        continue;
                    };
                    let place = rooms.get(&format!("{to:x}")).cloned().or(zones.place(to)?);
                    if let Some(place) = place.filter(|p| !p.is_empty()) {
                        exit_fallbacks.insert(
                            (zone, source(WARP_SOURCE, warp.x, warp.z)?),
                            own("ultra-exit-to", &[("place", &place)]),
                        );
                    }
                }
                let Some(body) = scripts.get(part) else {
                    continue;
                };
                let Some(program) = pawn::read(body) else {
                    continue;
                };
                let hashes = program.natives;
                let script = Script {
                    entry: py::floordiv(program.entry, 4),
                    order: program.instructions.keys().copied().collect(),
                    instructions: program.instructions,
                };
                let file = u16(&zones.rows, zone * zones::ZONE_ROW + 0x0C)?;
                let Some(&(begin, end)) = story_spans.get(file as usize) else {
                    continue;
                };
                let Ok(lines) = message_lines(&rom.read_part(
                    &story_archive,
                    story_start + begin,
                    end - begin,
                )?) else {
                    continue;
                };
                let Some(things) = records.things.get(part) else {
                    continue;
                };
                for thing in things {
                    let key = (zone, source(FURNITURE_SOURCE, thing.x, thing.z)?);
                    let labels: HashSet<String> = interaction_lines(&script, &hashes, thing.code)
                        .into_iter()
                        .filter_map(|line| lines.get(line as usize))
                        .filter_map(|raw| label(&plain(raw)))
                        .collect();
                    let name = (labels.len() == 1)
                        .then(|| labels.iter().next().expect("one label").clone());
                    if let Some(name) = &name {
                        proposed.entry(key).or_default().insert(name.clone());
                        if thing.script == 0
                            && zones::SIGNS.contains(&thing.kind)
                            && let Some(door) = nearest_door(thing, warps)
                        {
                            let door_key = (zone, source(WARP_SOURCE, door.x, door.z)?);
                            let before = proposed.get(&door_key).map_or(0, HashSet::len);
                            proposed.entry(door_key).or_default().insert(name.clone());
                            if proposed.get(&door_key).map_or(0, HashSet::len) > before {
                                self.door_names += 1;
                            }
                        }
                    }
                    if let Ok(Some((native, constant))) = script.native(thing.code)
                        && let Some(&hash) = usize::try_from(native)
                            .ok()
                            .and_then(|native| hashes.get(native))
                        && hash != SHOW_MESSAGE
                    {
                        by_native
                            .entry((hash, constant))
                            .or_default()
                            .push((key, name));
                    }
                }
            }
        }
        // A repeated native action is evidence that otherwise unnamed objects are the same kind.
        // Propagate only one ROM-derived label, and only from at least two occurrences.
        for occurrences in by_native.values() {
            if occurrences.len() < 2 {
                continue;
            }
            let labels: HashSet<String> = occurrences
                .iter()
                .filter_map(|(_, label)| label.clone())
                .collect();
            if labels.len() != 1 {
                continue;
            }
            let label = labels.into_iter().next().expect("one native label");
            for &(key, _) in occurrences {
                if !proposed.contains_key(&key) {
                    proposed.entry(key).or_default().insert(label.clone());
                    self.native_names += 1;
                }
            }
        }
        // A plate is a more specific name than the destination fallback. Keep the fallback only
        // where the ROM gave no direct, unambiguous name for that door.
        for (key, name) in exit_fallbacks {
            if proposed.get(&key).is_none_or(|names| names.len() != 1) {
                proposed.insert(key, HashSet::from([name]));
            }
        }
        for (key, names) in proposed {
            if names.len() == 1 {
                self.places
                    .insert(key, names.into_iter().next().expect("one name"));
            }
        }
        Ok(())
    }
}

fn source(kind: i64, x: f64, z: f64) -> Result<i64> {
    let key = (py::floor(x / CELL)? & 0xFFFF) << 16 | (py::floor(z / CELL)? & 0xFFFF);
    place_source(kind, key)
}

pub(crate) fn label(text: &str) -> Option<String> {
    let text = text.split_whitespace().collect::<Vec<_>>().join(" ");
    if text.is_empty() || text.chars().any(char::is_control) {
        return None;
    }
    // Navigation needs a noun phrase, while pressing A already lets the game read the complete
    // description. Keep only the first clause and remove common descriptive introductions.
    let first = text
        .split(['.', '!', '?', '。', '！', '？'])
        .next()
        .unwrap_or("")
        .trim_matches(|c: char| c.is_whitespace() || matches!(c, '"' | '“' | '”' | '「' | '」'));
    let prefixes = [
        "It is ",
        "It's ",
        "These are ",
        "This is ",
        "There is ",
        "There are ",
        "É um ",
        "É uma ",
        "É o ",
        "É a ",
        "São os ",
        "São as ",
        "Isto é ",
        "Isso é ",
        "Há um ",
        "Há uma ",
        "Há alguns ",
        "Há algumas ",
        "Há vários ",
        "Há várias ",
        "Há ",
        "Tem um ",
        "Tem uma ",
        "São ",
        "Tudo isto é ",
        "Tudo isso é ",
        "Parece que é ",
        "Está passando um ",
        "Está passando uma ",
        "Está cheio de ",
        "Está cheia de ",
        "Você olhou o ",
        "Você olhou a ",
        "Es un ",
        "Es una ",
        "Son los ",
        "Son las ",
        "C'est un ",
        "C'est une ",
        "È un ",
        "È una ",
        "Das ist ",
        "Dies ist ",
    ];
    let mut phrase = first;
    for prefix in prefixes {
        if phrase
            .get(..prefix.len())
            .is_some_and(|start| start.eq_ignore_ascii_case(prefix))
        {
            phrase = phrase[prefix.len()..].trim();
            break;
        }
    }
    let articles = [
        "a ", "an ", "the ", "um ", "uma ", "o ", "os ", "as ", "un ", "una ", "une ", "le ",
        "la ", "les ", "il ", "lo ", "die ", "der ", "das ",
    ];
    for article in articles {
        if phrase
            .get(..article.len())
            .is_some_and(|start| start.eq_ignore_ascii_case(article))
        {
            phrase = phrase[article.len()..].trim();
            break;
        }
    }
    let endings = [
        " “",
        " \"",
        " Preço ",
        " Pechincha ",
        " Só $",
        " Tire uma foto",
        " Ruas seguras",
    ];
    if let Some(at) = endings
        .iter()
        .filter_map(|ending| phrase.find(ending))
        .min()
    {
        phrase = phrase[..at].trim();
    }
    let clauses = [" estão ", " está ", " tem ", " traz ", " é um ", " é uma "];
    if let Some(at) = clauses
        .iter()
        .filter_map(|clause| phrase.find(clause))
        .min()
    {
        phrase = phrase[..at].trim();
    }
    for prefix in ["todo tipo de ", "algo escrito na ", "algo escrito no "] {
        if phrase
            .get(..prefix.len())
            .is_some_and(|start| start.eq_ignore_ascii_case(prefix))
        {
            phrase = phrase[prefix.len()..].trim();
            break;
        }
    }
    for ending in [" aqui", " ali", ", provavelmente"] {
        if phrase
            .get(phrase.len().saturating_sub(ending.len())..)
            .is_some_and(|end| end.eq_ignore_ascii_case(ending))
        {
            phrase = phrase[..phrase.len() - ending.len()].trim();
            break;
        }
    }
    let characters = phrase.chars().count();
    let words = phrase.split_whitespace().count();
    let limit = if words <= 1 { 40 } else { 72 };
    let starts_as_sentence = [
        "Achados raros ",
        "Vamos ",
        "Você é ",
        "Surfe ",
        "Os melhores ",
        "As melhores ",
    ]
    .iter()
    .any(|start| {
        phrase
            .get(..start.len())
            .is_some_and(|found| found.eq_ignore_ascii_case(start))
    });
    (!phrase.is_empty()
        && characters <= limit
        && words <= 10
        && !phrase.contains("...")
        && !phrase.ends_with(" de")
        && !starts_as_sentence)
        .then_some(phrase.to_string())
}

fn trainer_names(
    rom: &Rom,
    zones: &SunZones,
    names: &[String],
    classes: &[String],
) -> Result<IndexMap<i64, String>> {
    let trainers = crate::games::common::garc::garc_files(&rom.read(TRAINER_DATA)?)?;
    let mut standing: HashMap<i64, Vec<i64>> = HashMap::new();
    for area in zones.areas.values() {
        for part in &area.trainers {
            for record in part {
                let id = record.kind;
                let Some((data, name)) = usize::try_from(id)
                    .ok()
                    .and_then(|id| trainers.get(id).zip(names.get(id)))
                else {
                    continue;
                };
                // The event's script number is a trainer id only where the same id also names an
                // actual trainer. This excludes unrelated callbacks in the same numeric range.
                if label(name).is_none() {
                    continue;
                }
                standing.entry(record.code).or_default().push(u16(data, 0)?);
            }
        }
    }
    let mut out = IndexMap::new();
    for (model, found) in standing {
        let unique: HashSet<i64> = found.iter().copied().collect();
        if found.len() < 2 || unique.len() != 1 {
            continue;
        }
        let class = *unique.iter().next().expect("one trainer class");
        if let Some(name) = usize::try_from(class)
            .ok()
            .and_then(|class| classes.get(class))
            && let Some(name) = label(name)
        {
            out.insert(model, name);
        }
    }
    Ok(out)
}

pub(crate) fn nearest_door<'a>(
    sign: &zones::Record,
    warps: &'a [zones::Record],
) -> Option<&'a zones::Record> {
    let mut doors: Vec<(f64, &zones::Record)> = warps
        .iter()
        .filter(|warp| warp.kind == zones::WARP_DOOR && warp.zone == sign.zone)
        .map(|warp| {
            let dx = warp.x - sign.x;
            let dz = warp.z - sign.z;
            (dx * dx + dz * dz, warp)
        })
        .filter(|(distance, _)| *distance <= (6.0 * CELL) * (6.0 * CELL))
        .collect();
    doors.sort_by(|a, b| a.0.total_cmp(&b.0));
    let &(nearest, door) = doors.first()?;
    if doors
        .get(1)
        .is_some_and(|(next, _)| *next < nearest + CELL * CELL)
    {
        None
    } else {
        Some(door)
    }
}

fn model_tags(rom: &Rom, archive: &str, start: i64, span: (i64, i64)) -> Result<HashSet<i64>> {
    let (begin, end) = span;
    let prefix = rom.read_part(archive, start + begin, (end - begin).min(MODEL_NAMES))?;
    let bytes = if prefix.first() == Some(&0x11) {
        let packed = rom.read_part(archive, start + begin, end - begin)?;
        lz11_limit(&packed, Some(MODEL_NAMES))?
    } else {
        prefix
    };
    Ok(SPECIES_TAG
        .captures_iter(&bytes)
        .map(|tag| {
            tag[1]
                .iter()
                .fold(0, |n, digit| n * 10 + i64::from(digit - b'0'))
        })
        .collect())
}

fn pokemon_names(rom: &Rom, names: &[String]) -> Result<IndexMap<i64, String>> {
    let (start, spans) = garc_spans(rom, BATTLE_MODELS)?;
    let Some(&(begin, end)) = spans.first() else {
        return Ok(IndexMap::new());
    };
    let table = rom.read_part(BATTLE_MODELS, start + begin, end - begin)?;
    let mut species: HashMap<i64, HashSet<usize>> = HashMap::new();
    for number in 1..names.len() {
        let row = (number as i64 - 1) * 4;
        if row + 4 > table.len() as i64 {
            break;
        }
        let file = 1 + u16(&table, row)? * BATTLE_FILES;
        if let Some(&span) = spans.get(file as usize)
            && let Ok(tags) = model_tags(rom, BATTLE_MODELS, start, span)
            && tags.len() == 1
        {
            species
                .entry(*tags.iter().next().expect("one tag"))
                .or_default()
                .insert(number);
        }
    }
    let (start, spans) = garc_spans(rom, FIELD_MODELS)?;
    let mut out = IndexMap::new();
    for (code, span) in spans.into_iter().enumerate() {
        let Ok(tags) = model_tags(rom, FIELD_MODELS, start, span) else {
            continue;
        };
        if tags.len() != 1 {
            continue;
        }
        let Some(numbers) = species.get(tags.iter().next().expect("one tag")) else {
            continue;
        };
        if numbers.len() == 1 {
            let number = *numbers.iter().next().expect("one species");
            if let Some(name) = label(&names[number]) {
                out.insert(code as i64, name);
            }
        }
    }
    Ok(out)
}

pub(crate) struct Script {
    pub entry: i64,
    pub instructions: IndexMap<i64, (i64, Vec<i64>)>,
    pub order: Vec<i64>,
}

const SEARCH: i64 = 20;

fn index_of(order: &[i64], start: i64) -> Result<usize> {
    match order.iter().position(|&cell| cell == start) {
        Some(at) => Ok(at),
        None => Err(Error::value("tuple.index(x): x not in tuple")),
    }
}

impl Script {
    /// The entry point's cases: the number it is run for -> the cell its case starts at.
    pub fn cases(&self) -> Result<IndexMap<i64, i64>> {
        let Some(found) = self.first(self.entry, SWITCH)? else {
            return Ok(IndexMap::new());
        };
        let table = self.target(found)?;
        let (op, operands) = match self.instructions.get(&table) {
            Some((op, operands)) => (Some(*op), operands.as_slice()),
            None => (None, &[][..]),
        };
        if op != Some(CASETBL) || operands.is_empty() {
            return Ok(IndexMap::new());
        }
        let count = operands[0];
        let mut cases = IndexMap::new();
        for j in 0..count {
            if 3 + 2 * j < operands.len() as i64 {
                cases.insert(
                    operands[(2 + 2 * j) as usize],
                    table + 3 + 2 * j + py::floordiv(operands[(3 + 2 * j) as usize], 4),
                );
            }
        }
        Ok(cases)
    }

    /// The function a case at `start` calls before it jumps anywhere, or None.
    pub fn called(&self, start: i64) -> Result<Option<i64>> {
        let at = if self.instructions.contains_key(&start) {
            index_of(&self.order, start)? as i64
        } else {
            self.order.len() as i64
        };
        for &cell in py::slice(&self.order, at, at + SEARCH / 3) {
            let (op, _) = &self.instructions[&cell];
            if *op == CALL {
                return Ok(Some(self.target(cell)?));
            }
            if *op == JUMP {
                return Ok(None);
            }
        }
        Ok(None)
    }

    pub fn native(&self, number: i64) -> Result<Option<(i64, i64)>> {
        Ok(match self.call(number)? {
            Some((native, constants)) if constants.len() == 1 => Some((native, constants[0])),
            _ => None,
        })
    }

    /// The native the case `number` hands constants to, and the constants, the first
    /// argument first, or None: its first call is to a function that pushes only constants,
    /// the last argument first, and calls the native with their size. Each of Laverre Gym's
    /// panels hands native 56 three, x, the floor in squares of height and z (spike 258).
    pub fn call(&self, number: i64) -> Result<Option<(i64, Vec<i64>)>> {
        let case = self.cases()?.get(&number).copied();
        let function = match case {
            None => None,
            Some(case) => self.called(case)?,
        };
        let ops: Vec<&(i64, Vec<i64>)> = match function {
            None => Vec::new(),
            Some(function) => body(self, function)
                .iter()
                .map(|cell| &self.instructions[cell])
                .collect(),
        };
        if ops.is_empty() || ops[0].0 != pawn::PROC {
            return Ok(None);
        }
        let pushed: Vec<&(i64, Vec<i64>)> = ops[1..]
            .iter()
            .copied()
            .take_while(|one| one.0 == PUSH_P_C)
            .collect();
        let native = ops.get(1 + pushed.len()).copied();
        let Some(native) = native.filter(|native| {
            native.0 == SYSREQ_N && py::slice_from(&native.1, 1) == [4 * pushed.len() as i64]
        }) else {
            return Ok(None);
        };
        let Some(&called) = native.1.first() else {
            return Err(Error::index("tuple index out of range"));
        };
        let mut constants: Vec<i64> = Vec::new();
        for (_, operands) in pushed.iter().rev() {
            let Some(&constant) = operands.first() else {
                return Err(Error::index("tuple index out of range"));
            };
            constants.push(constant);
        }
        Ok(Some((called, constants)))
    }

    fn first(&self, start: i64, wanted: i64) -> Result<Option<i64>> {
        if !self.instructions.contains_key(&start) {
            return Ok(None);
        }
        let at = index_of(&self.order, start)? as i64;
        Ok(py::slice(&self.order, at, at + SEARCH)
            .iter()
            .copied()
            .find(|cell| self.instructions[cell].0 == wanted))
    }

    fn target(&self, cell: i64) -> Result<i64> {
        let Some((_, operands)) = self.instructions.get(&cell) else {
            return Err(Error::key(cell.to_string()));
        };
        let Some(first) = operands.first() else {
            return Err(Error::index("tuple index out of range"));
        };
        Ok(cell + py::floordiv(*first, 4))
    }
}

fn body(script: &Script, start: i64) -> Vec<i64> {
    let Some(index) = script.order.iter().position(|&cell| cell == start) else {
        return Vec::new();
    };
    let mut out = Vec::new();
    for &cell in script.order.iter().skip(index).take(128) {
        out.push(cell);
        if [RET, RETN].contains(&script.instructions[&cell].0) {
            break;
        }
    }
    out
}

fn reaches_message(script: &Script, hashes: &[i64], start: i64, depth: usize) -> bool {
    if depth == 0 {
        return false;
    }
    for cell in body(script, start) {
        let (op, args) = &script.instructions[&cell];
        if *op == SYSREQ_N
            && args.len() == 2
            && args[1] == 44
            && usize::try_from(args[0]).ok().and_then(|n| hashes.get(n)) == Some(&SHOW_MESSAGE)
        {
            return true;
        }
        if *op == CALL
            && args.len() == 1
            && reaches_message(script, hashes, cell + args[0] / 4, depth - 1)
        {
            return true;
        }
    }
    false
}

fn message_wrapper(script: &Script, hashes: &[i64], target: i64) -> bool {
    let cells = body(script, target);
    cells.windows(5).any(|run| {
        [20, 16, 12]
            .iter()
            .zip(run)
            .all(|(&offset, cell)| script.instructions[cell] == (PUSH_STACK, vec![offset]))
            && script.instructions[&run[3]] == (PUSH_P_C, vec![12])
            && script.instructions[&run[4]].0 == CALL
    }) && reaches_message(script, hashes, target, 4)
}

fn reachable(script: &Script, start: i64) -> Vec<i64> {
    let positions: HashMap<i64, usize> = script
        .order
        .iter()
        .enumerate()
        .map(|(index, &cell)| (cell, index))
        .collect();
    let mut queue = VecDeque::from([start]);
    let mut seen = HashSet::new();
    while let Some(cell) = queue.pop_front() {
        if seen.len() >= 256 || !seen.insert(cell) {
            continue;
        }
        let Some(&(op, ref args)) = script.instructions.get(&cell) else {
            continue;
        };
        if [RET, RETN].contains(&op) {
            continue;
        }
        let next = positions
            .get(&cell)
            .and_then(|index| script.order.get(index + 1))
            .copied();
        if (JUMP..=65).contains(&op) {
            if let Some(offset) = args.first() {
                queue.push_back(cell + offset / 4);
            }
            if op != JUMP
                && let Some(next) = next
            {
                queue.push_back(next);
            }
        } else if op == SWITCH {
            if let Some(next) = next
                && let Some((case_op, operands)) = script.instructions.get(&next)
                && *case_op == CASETBL
                && let Some(&count) = operands.first()
            {
                for index in 0..count {
                    if let Some(offset) = operands.get((3 + 2 * index) as usize) {
                        queue.push_back(next + 3 + 2 * index + offset / 4);
                    }
                }
            }
        } else if let Some(next) = next {
            queue.push_back(next);
        }
    }
    let mut out: Vec<i64> = seen.into_iter().collect();
    out.sort_by_key(|cell| positions.get(cell).copied().unwrap_or(usize::MAX));
    out
}

pub(crate) fn interaction_lines(script: &Script, hashes: &[i64], code: i64) -> Vec<i64> {
    let Some(case) = script
        .cases()
        .ok()
        .and_then(|cases| cases.get(&code).copied())
    else {
        return Vec::new();
    };
    let Some(callback) = script.called(case).ok().flatten() else {
        return Vec::new();
    };
    let cells = reachable(script, callback);
    let mut messages = Vec::new();
    let positions: HashMap<i64, usize> = script
        .order
        .iter()
        .enumerate()
        .map(|(index, &cell)| (cell, index))
        .collect();
    for &cell in &cells {
        let (op, args) = &script.instructions[&cell];
        let Some(&index) = positions.get(&cell) else {
            continue;
        };
        if *op != CALL || args.len() != 1 || index < 4 {
            continue;
        }
        if script.instructions[&script.order[index - 1]] != (PUSH_P_C, vec![12]) {
            continue;
        }
        let pushed: Vec<_> = (2..=4)
            .map(|n| &script.instructions[&script.order[index - n]])
            .collect();
        if pushed
            .iter()
            .any(|(op, values)| *op != PUSH_P_C || values.len() != 1)
        {
            continue;
        }
        let constants: Vec<_> = pushed.iter().map(|(_, values)| values[0]).collect();
        if constants[0] >= 0
            && (0..=3).contains(&constants[1])
            && (0..=3).contains(&constants[2])
            && message_wrapper(script, hashes, cell + args[0] / 4)
        {
            messages.push(constants[0]);
        }
    }
    messages.sort_unstable();
    messages.dedup();
    if messages.len() <= 12 {
        messages
    } else {
        Vec::new()
    }
}

#[cfg(test)]
pub(crate) fn interaction_line(script: &Script, hashes: &[i64], code: i64) -> Option<i64> {
    let messages = interaction_lines(script, hashes, code);
    (messages.len() <= 2)
        .then(|| messages.first().copied())
        .flatten()
}
