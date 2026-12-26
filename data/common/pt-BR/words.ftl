### What pa3ds says in words of its own, every game alike: the ways and distances on a map, the
### navigation keys' answers, P's guidance, touch mode, and what pa3ds says of itself (ADR-0040).
### A game's own `words.ftl` is read before this one. The game's own words, a place's name, a
### Pokémon's, never come from here: they are read from the player's ROM.
###
### A message's values are inserted as `{ $name }`: a number, or words pa3ds or the game has
### already put together, "Route 101". Each message says what it is said of, and the code says
### where (`own("steps")`).

## Ways and distances

# The ways of the compass, as a leg of a way, a direction key's answer and a bearing say them.
# North is up on the pad (spike 119).
way-north = norte
way-east = leste
way-south = sul
way-west = oeste
way-north-east = nordeste
way-south-east = sudeste
way-south-west = sudoeste
way-north-west = noroeste
# The ways of the player's own frame, soaring and on Lumiose's streets: "9 ahead 8 left".
way-ahead = à frente
way-behind = atrás
way-left = esquerda
way-right = direita
# Up and down the Circle Pad, as C says where a Super Training round's Pokémon stands:
# "7 up 2 left".
way-up = acima
way-down = abaixo
# So many steps one way: a leg of a way, "5 east", and half of a bearing, "3 east 2 north".
steps = { $count } { $way }
# A leg walked with a move, "Surf 3 south": the move's name is the game's.
leg-with = { $how } { $steps } { $way }
# Where something is when it is where the player stands.
here = aqui
# How far a thing stands above or below the player, in the game's units, 18 to a cell, where
# it is more than two cells' height: "ladder, 2 west, 54 above".
above = { $count } acima
below = { $count } abaixo
# A leg on Lumiose's rails, where up walks the way the camera looks and left and right turn the
# player (spike 105): "hold right, 5 forward, 3 back".
rail-forward = { $steps } para a frente
rail-back = { $steps } para trás
rail-hold-right = segure à direita
rail-hold-left = segure à esquerda
# A camera a tap left pointing between two ways, which a hold either way settles.
rail-angled = câmera em ângulo, segure para a esquerda, segure para a direita
# A leg in Glittering Cave, where the camera is behind the player and left, right and
# down turn them with it (spike 239): "turn left, 5 forward".
turn-right = vire à direita
turn-left = vire à esquerda
turn-around = vire-se

## The list of what is on the map, and the navigation keys' answers

# The categories the list is walked by (`things.CATEGORIES`), and soaring's (ORAS's
# `words.ftl`): "exits, 3".
category-all = tudo
category-exits = saídas
category-signs = interagíveis
category-obstacles = obstáculos
category-people = pessoas
category-items = itens
category-berries = bagas
category-ash = cinza
category-bike = bicicleta
category-riding = montaria
category-climbing = escalada
category-currents = correntes
category-arrows = setas
category-pokemon = Pokémon
# A category chosen, with how many things are in it.
key-category = { $category }, { $count }
# Where a thing is in its category, "1 of 3", and in a list of ways a boulder can be pushed.
position = { $number } de { $count }
# Nothing at all on the map's list that way, or nothing of the category chosen: "no exits north".
key-nothing-way = nada { $way }
key-none-way = sem { $category } { $way }
key-nothing-here = nada aqui
key-no-map = sem mapa
key-cant-walk-now = não é possível andar agora
# The ways a key steps through the list: list mode, direction mode and touch mode, which names
# the first thing to touch as it comes on.
key-list-mode = modo de lista
key-direction-mode = modo de direção
key-touch-mode = modo de toque, { $first }
# Ctrl and P, leaving out what Shift and P finds no way to, and putting it back.
key-unreachable-hidden = itens inacessíveis ocultos
key-unreachable-shown = itens inacessíveis mostrados
# Shift and P with no way being followed, and with one, which it drops.
key-path-off = rota desativada
key-no-path = sem caminho
# The battle keys out of a battle.
key-no-battle = sem batalha
# The battle keys in a battle before the game has drawn their side.
key-battle-not-shown = ainda não se mostra nada
# Y, the last line again, before pa3ds has said anything.
key-nothing-said = ainda não se disse nada
# Comma and period on something with only one way to it.
key-one-way = um caminho para isso
# An exit's arrival somewhere else on the map: "teleporter, 3 east, out at 10 north".
out-at = saída em { $bearing }
# Said for a thing on streets reached only through a teleporter, in place of how far it
# is: Anistar City Gym's walkways in space.
past-teleporter = depois de um teletransportador
# What an exit is called, then where it leads, when that is another place, the game's own word
# for it: "edge to Route 101".
leads-to = { $thing } para { $place }
# A sign named by its first line, the game's own words: "Route 1 sign", "Trainer Tips sign".
sign-saying = cartaz { $text }
# A thing's coordinates spanning several cells: "x 80 to 119".
span = { $low } até { $high }
# One of two or more: "north, east or west".
either = { $these } ou { $last }

## Big boulders

# The way a big boulder is pushed, chosen with comma and period: "push east, 2 of 2".
key-push = empurrar { $way }
boulder-into-hole = { $way } até um buraco
# What a big boulder can do, after where it is: "moveable north or east".
boulder-moveable = pode ser movida para { $ways }
boulder-immoveable = imóvel
# How far a big boulder has moved from where its room starts it, under `track_boulders`.
boulder-moved = moveu-se { $bearing }

## Renaming

rename-title = Renomear
# The box's words, for a thing: "Sign, 1 north. Called: Signpost 1".
rename-label = { $thing }, { $bearing }. { $name }
# And for whoever last spoke.
rename-speaker-label = A última pessoa que falou. { $name }
rename-called = Nome: { $name }
rename-not-named = Ainda sem nome
# The box's checkbox, for somebody or something that can be named alone, apart from everyone
# drawn as it.
rename-only-this-one = Somente este
# Said back once the box closes: what was renamed, as it was called when the box opened.
rename-now = { $thing } agora se chama { $name }
rename-no-name = { $thing } não tem nome
rename-the-last-speaker = a última pessoa que falou
rename-nothing = nada para renomear
rename-cannot = { $thing } não pode ser renomeado
rename-already = renomeação já aberta
rename-nobody-spoke = ninguém falou ainda

## P: the way to the thing chosen, and guiding the player along it

# A leg a move or a bike takes the player along, where the game's own name for it cannot be read:
# where it goes (`guide.OWN_MOVE_WORDS`). "Surf" and the bikes' names are the game's.
how-water = água
how-bush = arbusto
how-boulder = pedra grande
how-rock = rocha
how-waterfall = cachoeira
how-slope = declive
how-bumpy-slope = ladeira irregular
how-rail = trilho
# A hop sideways from one of the Acro Bike's rails onto the next beside it, B and the way pressed
# together, a press a hop: "Acro Bike 9 east, hop 3 south, Acro Bike 6 east" (spike 267).
how-hop = salto
# A hop up a bumpy slope, B held until the bike bounces in place, then the way with B still held:
# "bunny hop 2 north" (the Safari Zone, spike 267).
how-bunny-hop = bunny hop
# A step into one of Fortree Gym's rotating doors, which turns it: "push 1 west" (spike 161).
how-push = empurre
# A leg a current carries the player along (spike 208), and a run of them, by where it leaves
# them: "Surf 3 south, ride the current 28 west 4 north".
how-ride-the-current = siga pela corrente
p-current = siga pela corrente { $bearing }
# The step off a ridden Pokémon, from flat ground onto plain ground, and the rest of its leg: "get
# off 3 north" (spike 238). Getting on is said with the Pokémon's own name: "Rhyhorn 1 east".
# The step into a rock the ridden Pokémon smashes with A: "smash 1 east" (spike 238).
how-smash = quebre
# A leg along a climbing wall's face, and the handholds climbed in place before or after one:
# "climb 3 up, 6 east", "climb 6 west, climb 3 down, 1 west" (spike 245).
how-climb = escale
p-climb-up = suba { $holds } apoios
p-climb-down = desça { $holds } apoios
# A leg down a climbing wall's slide, which carries the player once they step onto its top:
# "slide 5 south" (spike 245).
how-slide = deslizar
# A leg along a grind rail, skated onto from the end cell before it, and a run of them, by
# where it lands the player: "3 east, grind the rail 17 east" (spike 247).
how-grind-the-rail = deslize pelo trilho
p-grind = deslize pelo trilho { $bearing }
# A leg a conveyor belt carries the player along, and a run of them, by where it leaves
# them: "3 north, ride the belt 7 west 4 north" (X's Poké Ball Factory, spike 259).
how-ride-the-belt = seguir pela esteira
p-belt = seguir pela esteira { $bearing }
# A leg an arrow tile pushes the player along, and a run of them, by where the push
# sets them down: "5 west, arrow pushes 3 west, 2 north" (Lysandre Labs, spike 265).
how-arrow-pushes = seta empurra
p-arrow = seta empurra { $bearing }
# A way that goes by the switch that turns the belts round, where the way there falls
# short with the belts as they run: the way to the switch, and the way on said once it
# is pressed: "switch first, 7 west, 17 south, 3 east" (X's Poké Ball Factory, spike 259).
p-switch-first = { $thing } primeiro, { $way }
# The step that grabs a vine and its ride, as one leg, said with the way faced to grab it and
# what the ride does: "3 north, face north, climb the vine up, 2 east" (spike 250).
how-climb-the-vine-up = suba pela trepadeira
how-climb-the-vine-down = desça pela trepadeira
how-swing-on-the-vine = balance-se na trepadeira
p-vine = vire para { $way }, { $how }
# How many more vines a way rides past its first, said after it in place of the rest: "face
# north, climb the vine up, then 16 more vines" (spike 250).
p-more-vines = { $count ->
    [one] depois, mais 1 trepadeira
   *[other] depois, mais { $count } trepadeiras
}
# How many more teleporters a way takes past its first, said after it in place of the rest: "6
# north, teleporter, then 3 more teleporters" (spike 258).
p-more-teleporters = { $count ->
    [one] depois mais 1 teletransportador
   *[other] depois mais { $count } teletransportadores
}
# A run of steps up or down a ramp, said as one leg by the way it starts, the key held all along
# it: "up the ramp 25 south-east" (spike 248).
how-up-the-ramp = suba a rampa
how-down-the-ramp = desça a rampa
# The way chosen to push a big boulder, before the way to its side: "to push east: 3 west".
p-to-push = para empurrar { $way }:
# A step to line up with the next leg, where a wall's corner would catch the player: "a little
# west, then 5 north" (spike 202), and once they have.
p-nudge = um pouco para { $way }
p-nudge-then = { $nudge }, depois
p-lined-up = alinhado
# A way that goes as near as it can: "5 east, then can't continue, Team Magma Grunt in the way".
p-then-cant-continue = então não é possível continuar
p-cant-continue = não é possível continuar
p-in-the-way = { $thing } no caminho
# Where P's way falls short and Shift and P's goes on, every move or bike its steps need, as
# a list: "10 south, then can't continue, requires Acro Bike and Surf".
p-requires = requer { $move }
# Under the sea, where the way goes on from another dive spot (spike 165).
p-surface = suba à superfície e vá ao ponto de mergulho { $bearing }
# A leg that crosses into another place, said with it: "10 east into Route 117".
p-into = { $leg } entrando em { $place }
# A way over a room of thin ice, which cracks every tile on the way (spike 167).
p-and-ice-cleared = e todo o gelo foi quebrado
p-ice-cleared = todo o gelo foi quebrado
p-no-path-to = nenhum caminho para { $thing }
# What P says where it finds no way at all: in a game whose ground is not read yet, and off the
# streets of Lumiose the game has loaded.
p-no-route-in-game = ainda não há rota neste jogo
p-no-route-on-streets = não há rota nestas ruas
# What the way led to has gone: a person walked off, a ball was picked up.
p-gone = { $thing } desapareceu

## Touch mode

touch-nothing = nada para tocar
touch-no-drag = nada para arrastar
# A message on the bottom screen waiting for a tap to go on, as Super Training's welcome: its ▼.
touch-continue = continuar
# A tap asked for where pa3ds cannot tap, and one Azahar is not listening for.
touch-off = modo de toque desativado

# Shift, or a key bound to drag, holding a touch on a button, and let go of, with the touch
# where it was carried to.
touch-holding = segurando { $target }
touch-dropped = solto em { $target }

## What the field shows without words

# The Dowsing Machine's lights, said as they change: how near a hidden item is, never where
# (spike 145).
dowsing = Detector de Itens: { $light }
dowsing-blue = azul
dowsing-green = verde
dowsing-yellow = amarelo
dowsing-red = vermelho
dowsing-nothing = nada
# Whether the decoration held over a Secret Base's cell fits there, before the cell's words
# (spike 154).
decorating-placeable = pode ser colocado
decorating-not-placeable = não pode ser colocado

## The Pokédex's habitat map (spike 152)

# A place drawn as the Pokémon's, then how it is found there, by the icons the top screen draws
# in colour. The DexNav's icons say how they are met in the same
# words: "Marill water" (2026-10-20).
habitat-found = Encontrado em { $place }
habitat-grass = grama
habitat-water = água
habitat-fishing = pesca

## Super Training and Pokémon-Amie (spikes 198 and 200)

# A goal of a regimen's, which a tap shoots at: the game's dialogue speaks of "the white goals"
# and "red goals" and names none.
training-goal = alvo
training-red-goal = alvo vermelho
# A Balloon Bot's barrier, shot as a goal is: the game's coach speaks of "a barrier"
# and names no picture.
training-barrier = barreira
# A ball of the Balloon Bot's in flight, said interrupting: the game says nothing.
training-shot-coming = disparo vindo
# The clock, every half minute and at ten seconds: "1:30 left".
training-left = { $time } restante
# The bag hanging beside the Pokémon when none is in use, as touch mode offers it; the game never
# names it, and a tap on it can find a training bag.
training-empty-bag = saco vazio
# Said as the game draws a "!" over the Pokémon: it has finished its training bag, and a tap on it
# gives the bag's effect. Core Training is the game's name for hitting the bag: use your language's
# game's own word for it, as its Super Training says it.
training-bag-finished = { $pokemon } tem terminado o Treinamento Baseie
# Said as the Pokémon on Super Training's page starts to rest, the game drawing an icon over it:
# it will not do a regimen until a tap on it wakes it.
training-resting = { $pokemon } está descansando
# What R says on Super Training's page: each stat by how many fifths of the chart it fills, "HP 2
# of 5" (`amie-meter`), or with the Extra on its points, "HP 12"; and the total's label.
training-stat = { $stat } { $points }
training-total = total
training-total-points = total { $points } de { $full }
# A press held on a goal: said as its aura comes, and let go then it is a Charged Shot; and if it
# burns out with the press still down.
training-charged = carregado
training-fizzled = se apagou
# A Balloon Bot's ball stopped by the barrier the L button raises.
training-blocked = bloqueado
# What C says in a round with the Pokémon where it started, within half a step.
training-at-start = na saída
# The moment to raise the barrier or dodge, where it is asked for in words.
training-block-now = agora
# The meter low in the middle of a round's top screen, as R says it: "energy 4 of 5". The game's
# coach calls it "how much energy your Pokémon has".
training-energy = energia
# R with nothing to read yet, where the game's error sound is off.
training-no-numbers = ainda sem dados
# The regimen menu's count of the Pokémon's medals, which the game writes "x 0" beside a picture
# of a medal.
training-medals = { $count ->
    [one] 1 medalha
   *[other] { $count } medalhas
}
# Pokémon-Amie's Pokémon as touch mode offers it, a press that beckons it to turn round and come
# up close, and where a Poké Puff is let go: "beckon Sceptile".
amie-beckon = chamar a { $pokemon }
# A Pokémon of another player's visiting the Pokémon-Amie page, as touch mode offers it.
amie-visitor = { $pokemon } de visita
# The stylus the arrows move over the Pokémon in Pokémon-Amie, as touch mode offers it, by the kind
# of part it is on, "stylus, head", or alone where pa3ds cannot tell; a tap or a drag on it rubs
# there.
amie-stylus = lápis
amie-stylus-on = lápis, { $part }
# An arrow that would take the stylus off the screen, where the game's error sound is off.
amie-stylus-edge = borde
# A Pokémon too big for the bottom screen, as touch mode offers it: the game keeps it on the top
# screen until a press held at the touch screen's top edge brings it down. What is said once it
# has moved.
amie-view-down = fazer baixar a { $pokemon }
amie-view-up = devolver acima a { $pokemon }
amie-view-came-down = { $pokemon } tem baixado
amie-view-went-up = { $pokemon } tem voltado acima
# What a Pokémon in Pokémon-Amie is seen doing, as it starts or stops, with the Amie setting
# descriptions on. Your hand is the one Amie draws where the stylus is.
amie-mood-coming = { $pokemon } se acerca a você
amie-mood-back-turned = { $pokemon } está de costas
amie-mood-turned-round = { $pokemon } se deu a volta
amie-mood-dozing = { $pokemon } está dando cabezadas
amie-mood-asleep = { $pokemon } se dormiu
amie-mood-awake = { $pokemon } se acordou
amie-mood-too-full = { $pokemon } não pode comer mais
amie-mood-puff-seen = { $pokemon } não lhe tira olho ao { $puff }
amie-mood-reaching = { $pokemon } tenta atingir o { $puff }
amie-mood-eating = { $pokemon } está comendo
amie-mood-eaten = { $pokemon } se terminou o { $puff }
amie-mood-puff-fell = o { $puff } se caiu
amie-mood-picky = { $pokemon } franze o cenho e se aparta
amie-mood-watching = { $pokemon } está olhando sua mão
amie-mood-looking-around = { $pokemon } está olhando a sua ao redor
amie-mood-hand-raised = { $pokemon } está levantando a mão
amie-mood-your-face = { $pokemon } se acerca a sua cara
# What a pet, a puff or a high five shows, with the same setting on: the hearts that float up, and
# the happy dance a puff brings. A pet that gives no hearts and costs Enjoyment was disliked.
amie-hearts = { $count ->
    [one] 1 coração
   *[other] { $count } corações
}
amie-high-five = A Choque!
amie-mood-disliked = A { $pokemon } não gostou...
amie-mood-closer = { $pokemon } está louco de alegria, e brotam corações
amie-mood-best-friends = { $pokemon } salta como louco em uma chuva de corações
# One of Amie's three numbers, the game's own word for it and how many of its five icons are
# filled, on the Switch screen and on the key that says them in Amie itself.
amie-meter = { $label } { $count } de 5
# The kinds of part the stylus says as it comes onto one. The game names none: Amie paints each
# kind a grey of its own, the same on every Pokémon, and reacts to each in its own way, a burn on
# a flame, a shock on sparks. Off is off the Pokémon, and says which.
amie-part-off = fora de { $pokemon }
amie-part-head = cabeça
amie-part-body = corpo
amie-part-right-eye = olho direito
amie-part-left-eye = olho esquerdo
amie-part-eye = olho
amie-part-right-ear = orelha direita
amie-part-left-ear = orelha esquerda
amie-part-hand = mão
amie-part-spikes = pinchos
amie-part-ghostly = fantasmal
amie-part-flame = lume
amie-part-sparks = faíscas
amie-part-slime = baba
amie-part-sludge = lodo
amie-part-ice = gelo
amie-part = parte
# A tile of Pokémon-Amie's Tile Puzzle, as a spreadsheet names a cell, its column a letter from A
# and its row a number from 1 (puzzle-cell): "B3" the second column of the third row. Then where
# the piece of the picture it shows belongs: "B1, in place", "B1, goes to D3". The game says
# neither.
puzzle-cell = { $column }{ $row }
puzzle-home = { $tile }, no lugar
puzzle-goes = { $tile }, vai para { $home }
# Tile Puzzle's picture, described once a puzzle where descriptions are on: three of the player's
# Pokémon, said left to right, "Metagross on the left, Pikachu Rock Star in front, Blaze on the
# right". The game says nothing of it.
puzzle-picture-left = { $pokemon } à esquerda
puzzle-picture-front = { $pokemon } à frente
puzzle-picture-right = { $pokemon } à direita
# The tile tapped first, which the next tap swaps with.
puzzle-picked = { $tile }, selecionada
# A Pokémon of Pokémon-Amie's Berry Picker and the berry its bubble shows, said as the bubble comes
# and offered in touch mode to let a dragged berry go on: "Treecko wants Pinap Berry". The game
# shows the berry and says nothing. With `[pa3ds.amie] berry_first`, the berry first, in the order
# it is given, its key and then the Pokémon's: "Pinap Berry for Treecko". Without the Pokémon,
# where its record cannot be read: "Pinap Berry wanted".
berry-picker-wants = { $pokemon } quer { $berry }
berry-picker-for = { $berry } para { $pokemon }
berry-picker-wanted = { $berry } desejada
# Berry Picker's three Pokémon in the game's own order, which its keys go by, said as a round is
# about to start: "Blaze, Pikachu Rock Star and Windsong".
berry-picker-lineup = { $first }, { $second } e { $third }
# Berry Picker's own keys, where the game's error sound is off: a Pokémon's key while it is down
# or wants nothing, and a key with no berry or Pokémon in this round, by its number, "no berry 6".
berry-picker-not-up = { $pokemon } não está disponível
berry-picker-no-berry = sem fruta { $number }
berry-picker-no-pokemon = sem Pokémon { $number }
# A ball of yarn of Pokémon-Amie's Head It, said as it comes by the Pokémon it falls at, the one a
# tap heads it back: "Ralts". The game shows the ball and says nothing. Without the Pokémon, where
# its record cannot be read: "ball of yarn".
head-it-ball = { $pokemon }
head-it-ball-nobody = bola de lã
# Head It's own keys, where the game's error sound is off: a Pokémon's key, by its number left to
# right, while no Pokémon stands there or no ball falls, "no Pokémon 3".
head-it-no-pokemon = sem Pokémon { $number }
# Head It's score key, where the game's error sound is off, while no score is on the
# screen: before a round starts and after it ends.
head-it-no-score = sem pontuação
# Head It's three Pokémon left to right, its keys' order, said as each round's opening starts:
# "Metagross, Pikachu and Windsong".
head-it-lineup = { $first }, { $second } e { $third }
# At a round's results, with the cue on: pa3ds's own estimate of the player's lead, how long after
# each "!" they pressed that Pokémon's key, for the head_it_lead setting. Said as pa3ds's, so no
# one takes it for the game's.
head-it-estimate = o pa3ds estima sua antecedência em relação ao aviso em { $seconds } segundos, com base em { $taps } toques

## What pa3ds says of itself

app-waiting = Aguardando o jogo
app-ready = pa3ds pronto
# Said where "pa3ds ready" would be, by a pa3ds started over one that was running (ADR-0039).
app-restarted = pa3ds reiniciado
# A reader that failed, logged and snapshotted (ADR-0019).
app-reader-error = Erro de leitura
# The rename box's buttons.
dialog-ok = OK
dialog-cancel = Cancelar
# pa3ds's own window, opened when pa3ds is double-clicked: its title, and its menus and their
# items. The letter after & is the one that opens it, underlined, with Alt on a menu.
window-title = Pokémon Access 3DS
window-menu-mod = &Mod
# The Rust port's alone, which updates itself; the Python has no updater.
window-updates = Verificar &atualizações
window-exit = &Sair
window-menu-azahar = &Azahar
window-azahar-portable = Baixar Azahar &portátil
window-azahar-installer = Baixar Azahar pelo &instalador
window-menu-help = &Ajuda
# Each opens a page of the manual in the browser.
window-documentation = &Documentação...
window-keys = &Comandos de teclas...
window-amie = &Poké Recreio...
window-known-issues = &Problemas conhecidos...
window-translating = &Tradução...
window-changelog = &Registro de alterações...
window-settings-guide = &Guia de configurações...
window-issues = &Informar um problema no GitHub

## The settings: each one's name in the settings dialog, and what it does, said after the
## name there and above the setting in config.toml
setting-pa3ds-keys = Responder às teclas do mod
setting-pa3ds-keys-about = Permitir as teclas do pa3ds e associar os botões do Azahar conforme definido em keys.toml.
setting-pa3ds-poll_rate = Leituras por segundo
setting-pa3ds-poll_rate-about = Quantas vezes o jogo é lido por segundo: 60, a taxa de quadros do próprio jogo; 30 para uma máquina mais lenta.
setting-pa3ds-azahar_folder = Pasta do Azahar portátil
setting-pa3ds-azahar_folder-about = A pasta que contém um Azahar portátil, com azahar.exe e uma pasta user; deixe em branco para um Azahar instalado normalmente, cujas configurações ficam em AppData. O pa3ds preenche este campo quando você escolhe a pasta solicitada.
setting-pa3ds-hide_window = Ocultar a janela do mod enquanto Azahar estiver aberto
setting-pa3ds-hide_window-about = Ocultar a janela aberta pelo pa3ds enquanto o Azahar estiver aberto, evitando que ela apareça no Alt+Tab entre você e o jogo; false mantém a janela visível para que o OBS grave os sons do pa3ds por meio dela.
setting-pa3ds-ui-pauses = Pausas no texto da tela
setting-pa3ds-ui-pauses-about = Coloque pausas entre partes do texto da tela ditas juntas: dois pontos após um rótulo, como em "OT: Raiden", e uma vírgula entre o resto. Também faz uma pausa entre as duas direções, como em "4 leste, 1 norte".
setting-pa3ds-ui-interrupt = Menus interrompem a fala
setting-pa3ds-ui-interrupt-about = Interromper a fala quando o cursor de um menu se mover, em vez de colocá-la na fila; as teclas do próprio pa3ds sempre interrompem.
setting-pa3ds-ui-unfocused = Fale enquanto Azahar estiver em segundo plano
setting-pa3ds-ui-unfocused-about = Continuar falando o que o jogo mostra enquanto outra janela estiver em primeiro plano; caso contrário, o pa3ds fica em silêncio, exceto para suas próprias teclas e mensagens.
setting-pa3ds-ui-descriptions = Descrições de cenas
setting-pa3ds-ui-descriptions-about = Descrever as cenas que o jogo mostra sem palavras, como Groudon despertando. Cada descrição é falada depois da linha de texto que antecede a cena. Apenas algumas cenas foram descritas até agora.
setting-pa3ds-ui-trainer_party = Quantos Pokémon tem um treinador
setting-pa3ds-ui-trainer_party-about = Ao começar um combate contra um treinador, depois da linha em que desafia você, dizer quantos Pokémon tem ("text"), soar um pitido por cada um ("beeps") ou nenhuma das duas coisas ("off"). Os pitidos soam tão forte como os tons de [pa3ds.audeu].
setting-pa3ds-ui-trainer_party-text = Dizê-lo
setting-pa3ds-ui-trainer_party-beeps = Um pitido por cada um
setting-pa3ds-ui-trainer_party-off = Nenhuma das duas
setting-pa3ds-ui-language = Idioma
setting-pa3ds-ui-language-about = Idioma das mensagens do pa3ds. Deixe em branco para seguir o idioma detectado no jogo. Escolha Português do Brasil (pt-BR) se usar uma tradução brasileira sobre uma ROM em outro idioma.
setting-pa3ds-audio-tones = Volume relativo para tons
setting-pa3ds-audio-tones-about = Volume do tom curto emitido quando o cursor do mapa ou o modo de toque se move. O tom fica mais agudo quanto mais acima e mais à direita quanto maior a posição horizontal: 1 tem o volume do jogo, 0.5 tem metade, 1.5 é mais alto e 0 silencia; na janela de configurações, 100 por cento corresponde ao volume do jogo.
setting-pa3ds-audio-footsteps = Volume relativo para passos
setting-pa3ds-audio-footsteps-about = Volume dos passos do próprio pa3ds em terrenos onde o jogo não os reproduz, como ruas, pisos e cavernas: 1 tem o volume do jogo, 0.5 tem metade, 1.5 é mais alto e 0 silencia; na janela de configurações, 100 por cento corresponde ao volume do jogo.
setting-pa3ds-audio-ticks = Volume relativo dos tiques do relógio
setting-pa3ds-audio-ticks-about = O volume do tom curto tocado a cada segundo do relógio de um jogo, como nos jogos do Pokémon-Amie; o próprio relógio é anunciado a cada meio minuto e nos últimos segundos: 1 é tão alto quanto o jogo, 0,5 é metade do volume, 1,5 é mais alto e 0 desativa, como vem por padrão; na janela de configurações, é mostrado em porcentagem, sendo 100 tão alto quanto o jogo.
setting-pa3ds-audio-feedback_sounds = Volume relativo dos sons de resposta
setting-pa3ds-audio-feedback_sounds-about = O volume dos sons curtos do próprio jogo que confirmam o que uma tecla fez: os sons do PC Box ao pegar e soltar um Pokémon, quando o modo de toque pega e solta algo arrastável, o som de erro do jogo quando uma tecla não pode fazer nada, como quando uma rodada do Berry Picker não tem determinada fruta, e o aviso do Head It. Em 0, o pa3ds anuncia "segurando", "solto em" e o motivo, e não toca o aviso: 1 é tão alto quanto o jogo, 0,5 é metade do volume e 1,5 é mais alto; na janela de configurações, é mostrado em porcentagem, sendo 100 tão alto quanto o jogo.
setting-pa3ds-navigation-positions = Anunciar posição na lista
setting-pa3ds-navigation-positions-about = Diga onde uma coisa está na lista, como em “porta, 1 de 3”.
setting-pa3ds-navigation-position_first = Listar posição antes das direções
setting-pa3ds-navigation-position_first-about = Diga o local da lista antes do caminho até ele, “porta, 1 de 3, 1 norte”; false diz "porta, 1 norte, 1 de 3".
setting-pa3ds-navigation-turn_by_turn = Direções passo a passo
setting-pa3ds-navigation-turn_by_turn-about = Assim que P tiver encontrado o caminho, diga cada curva à medida que for alcançada; false diz o caminho uma vez, e P diz novamente de onde você está.
setting-pa3ds-navigation-guide_to_hidden = Guia para descobertas de DexNav
setting-pa3ds-navigation-guide_to_hidden-about = Quando uma busca do DexNav encontrar o Pokémon procurado, ou quando o DexNav encontrar um por conta própria enquanto estiver aberto e você estiver no modo de toque, traçar o caminho até ele como P e manter P seguindo esse caminho, independentemente da posição da lista; um Pokémon encontrado com o AreaNav aberto não altera a rota.
setting-pa3ds-navigation-track_boulders = Acompanhar o movimento das pedras grandes
setting-pa3ds-navigation-track_boulders-about = Informar quanto uma pedra grande se moveu desde a posição inicial da sala, como em "pedra grande, 2 leste, moveu-se 1 norte", para que você saiba qual delas empurrou; o jogo mostra a posição atual, mas não a posição inicial de cada pedra.
setting-pa3ds-navigation-hide_door_signs = Ocultar placas de porta
setting-pa3ds-navigation-hide_door_signs-about = Deixe uma placa fora da lista quando tudo o que ela diz é o nome de uma porta ao lado dela, como "Apt. 13 Wattson's Home" de Mauville Hills; uma placa que diz mais, como faz uma academia, fica.
setting-pa3ds-navigation-show_y = Anunciar altura
setting-pa3ds-navigation-show_y-about = Informar também a altura, como y depois de x e z, quando C disser onde você está e Shift+C disser onde está o item selecionado: "x 71, z 35, y 20"; nas unidades do jogo, 18 correspondem à largura de uma célula. A altura é omitida quando o pa3ds não a conhece, como em Sun e Moon.
setting-pa3ds-navigation-sort_by_distance = Classificar por distância
setting-pa3ds-navigation-sort_by_distance-about = No modo de lista, ordenar primeiro o que estiver mais perto, mudando a ordem enquanto você anda; false mantém cada item na mesma posição, seguindo a ordem das tabelas do jogo, para ajudar a reconhecer quais casas já foram visitadas. O modo de direção sempre ordena pelo mais próximo.
setting-pa3ds-touch-wrap = Voltar ao início
setting-pa3ds-touch-wrap-about = No modo de toque, passar do último botão de volta ao primeiro e da linha inferior de volta à superior; se desativado, para nas extremidades, de modo que pressionar O algumas vezes sempre termina na linha inferior.
setting-pa3ds-touch-next_row = Avançar para a próxima linha
setting-pa3ds-touch-next_row-about = No modo de toque, J e L avançam para a linha de cima ou de baixo ao chegar ao fim de uma linha; se desativado, permanecem na mesma linha, de modo que pressionar L algumas vezes sempre termina à direita.
setting-pa3ds-touch-drag = Como arrastar
setting-pa3ds-touch-drag-about = Mantenha Shift ou a tecla configurada em keys.toml para arrastar e solte a tecla para largar. No modo alternar, toque uma vez para pegar e outra para largar. Pokémon-Amie e Pokémon Refresh usam esse gesto.
setting-pa3ds-touch-drag-hold = Manter Shift pressionado
setting-pa3ds-touch-drag-toggle = Tocar para pegar e tocar para soltar
setting-pa3ds-amie-descriptions = Descrever o que faz o Pokémon
setting-pa3ds-amie-descriptions-about = No Pokémon-Amie e no Pokémon Refresh, descreve as animações do Pokémon, como olhar ao redor, acompanhar sua mão, comer ou erguer a pata para um toca aqui.
setting-pa3ds-amie-fidgets = Descrever os movimentos espontáneos do Pokémon
setting-pa3ds-amie-fidgets-about = Com as descrições ativadas, anuncia também os pequenos movimentos espontâneos do Pokémon.
setting-pa3ds-amie-berry_first = Berry Picker anuncia a fruta primeiro
setting-pa3ds-amie-berry_first-about = Anuncia cada Pokémon que quer uma fruta na ordem em que você a entrega, primeiro a fruta e depois o Pokémon, "Fruta Pinap para Pikachu"; se desativado, anuncia primeiro o Pokémon, "Pikachu quer Fruta Pinap".
setting-pa3ds-amie-one_at_a_time = Berry Picker anuncia um Pokémon por vez
setting-pa3ds-amie-one_at_a_time-about = Anuncia um Pokémon que quer uma fruta por vez e o próximo depois que você entrega uma fruta ou o Pokémon anunciado vai embora; se desativado, anuncia cada um quando aparece.
setting-pa3ds-amie-head_it_cue = Head It avisa quando tocar
setting-pa3ds-amie-head_it_cue-about = No Head It, toca o som de "!" do próprio jogo quando chega o momento de rebater uma bola, com a antecedência definida abaixo antes de ela alcançar o Pokémon, no ouvido correspondente ao lado do Pokémon e nos dois ouvidos para o Pokémon do meio; requer que os sons de resposta estejam ativados.
setting-pa3ds-amie-head_it_lead = Antecedência do aviso do Head It
setting-pa3ds-amie-head_it_lead-about = Quantos segundos antes de uma bola alcançar o Pokémon o aviso é tocado, aproximadamente o tempo entre você ouvi-lo e pressionar a tecla do Pokémon. Ao final de cada rodada, o pa3ds anuncia uma estimativa da sua antecedência para você colocar aqui. Aumente se seus toques chegarem tarde e diminua se chegarem cedo.
setting-pa3ds-amie-berry_picker_style = Como distingue Recogebayas aos Pokémon
setting-pa3ds-amie-berry_picker_style-about = Em Recogebayas, dizer um Pokémon por seu nome ("name"), por seu próprio grito ("cry") ou por ambos ("both"). O grito chega desde seu lugar no alinhamento da rodada, apareça onde apareça: o primeiro no ouvido esquerdo, o segundo nos dois, o terceiro no direito. O grito precisa os sons de resposta ativados; onde não pode soar, se diz o nome.
setting-pa3ds-amie-berry_picker_style-name = Nome
setting-pa3ds-amie-berry_picker_style-cry = Grito
setting-pa3ds-amie-berry_picker_style-both = Nome e grito
setting-pa3ds-amie-head_it_style = Como distingue Usa a cabeça aos Pokémon
setting-pa3ds-amie-head_it_style-about = Em Usa a cabeça, dizer o Pokémon ao que cai um ovillo por seu nome ("name"), por seu próprio grito ("cry"), por ambos ("both") ou por nenhum ("none"), para ficar só com o aviso. O grito chega desde seu lugar no alinhamento da rodada: o primeiro no ouvido esquerdo, o segundo nos dois, o terceiro no direito. O grito precisa os sons de resposta ativados; onde não pode soar, se diz o nome.
setting-pa3ds-amie-head_it_style-name = Nome
setting-pa3ds-amie-head_it_style-cry = Grito
setting-pa3ds-amie-head_it_style-both = Nome e grito
setting-pa3ds-amie-head_it_style-none = Nenhum
setting-pa3ds-amie-head_it_score = Usa a cabeça diz a pontuação ao mudar
setting-pa3ds-amie-head_it_score-about = Em Usa a cabeça, dizer a pontuação, o combo e cada falha quando chegam, a pontuação e o combo uma vez enquanto seguem subindo; false deixa-os à tecla de pontuação de Usa a cabeça (R), que os diz com o tempo ou as oportunidades que ficam cada vez que a pulse.
setting-pa3ds-extras-conditions = Condições do concurso como números
setting-pa3ds-extras-conditions-about = Informar numericamente as condições de Concurso de um Pokémon no resumo e no Estojo de Pokéblocos, onde o jogo as representa por uma estrela. Os números são mais precisos do que o desenho que o pa3ds não consegue ler.
setting-pa3ds-training-shot_cue = Quando um Globot dispara
setting-pa3ds-training-shot_cue-about = Em um Superentrenamiento, como ouve que um Globot dispara: o som de alerta do jogo, as palavras «disparo em caminho» ou nada. Sem sons de resposta, diz-se com palavras.
setting-pa3ds-training-shot_cue-sound = Som
setting-pa3ds-training-shot_cue-speech = Voz
setting-pa3ds-training-shot_cue-off = Não
setting-pa3ds-training-block_cue = Quando bloquear ou esquivar
setting-pa3ds-training-block_cue-about = Em um Superentrenamiento, como ouve que um disparo está a ponto de chegar: o «!» do jogo, a palavra «agora» ou nada. Sem sons de resposta, diz-se com palavras.
setting-pa3ds-training-block_cue-sound = Som
setting-pa3ds-training-block_cue-speech = Voz
setting-pa3ds-training-block_cue-off = Não
setting-pa3ds-training-block_lead = Antelación do aviso de bloqueio
setting-pa3ds-training-block_lead-about = Quantos segundos dantes de que chegue um disparo se dá o aviso. Uma barreira dura menos de um segundo desde que pulsa L.
setting-pa3ds-extras-base_stats = Estatísticas do Superentrenamiento em números
setting-pa3ds-extras-base_stats-about = R diz na página de Superentrenamiento os pontos de cada estatística, que o jogo desenha como gráfico, em vez de uma proporção aproximada.
setting-pa3ds-extras-hidden_items = Itens ocultos
setting-pa3ds-extras-hidden_items-about = Listar como "item oculto" os itens que ainda não foram encontrados. "underwater" lista somente os que estão debaixo d'água, onde o Detector de Itens não pode ser usado; "all" lista todos os itens ocultos; "off" não lista nenhum.
# What each of the hidden items setting's words is called in the settings dialog.
setting-pa3ds-extras-hidden_items-off = Desligado
setting-pa3ds-extras-hidden_items-underwater = Sob o mar
setting-pa3ds-extras-hidden_items-all = Em todos os lugares
# The settings dialog: its title, its pages, and what is not a setting's.
settings-title = Configurações de mod
settings-page-general = Geral
settings-page-speech = Fala
settings-page-audio = Áudio
settings-page-navigation = Navegação
settings-page-touch = Modo de toque
settings-page-amie = Pokémon-Amie
settings-page-training = Superentrenamiento
settings-page-extras = Extras
settings-browse = &Navegar...
# The first of the languages pa3ds can speak in: none chosen.
settings-language-game = Idioma do jogo
# Asked once settings are applied.
settings-restart = Reiniciar o pa3ds agora para aplicar estas configurações? Se você escolher Não, elas serão aplicadas na próxima inicialização do pa3ds.
settings-unwritten = pa3ds não conseguiu escrever { $path }, então nada mudou.
dialog-apply = &Aplicar
window-settings = &Configurações...
# This language's own name, in itself, as the settings dialog lists it among the others.
language-name = Português do Brasil

## As pa3ds starts: its keys, its settings and Azahar's

# Two or more things, as a list is heard: "c, d and the C-stick".
both = { $these } e { $last }
# The emulator's buttons pa3ds's keys sit on, the buttons by Azahar's names for them.
keys-taken = pa3ds usa { $controls }
keys-applied = teclas aplicadas ao Azahar
keys-waiting = feche o Azahar e inicie o pa3ds novamente para aplicar suas teclas
# A key pa3ds gained that the player's file already uses for something else (ADR-0022).
keys-commented-out = nova tecla comentada em { $file }: { $key } para { $action }, porque { $key } já está atribuída a { $taken }
keys-edit-to-choose = edite { $file } para escolher
# A file of the player's that will not parse; the problem is the TOML reader's own words.
file-unreadable = { $file } não pôde ser lido: { $problem }. Corrija-o ou exclua-o para pa3ds escrever um novo
# The Azahar settings pa3ds writes (ADR-0026).
azahar-settings-applied = Configurações do Azahar aplicadas
azahar-settings-waiting = feche o Azahar e inicie o pa3ds novamente para aplicar as configurações
azahar-settings-missing = As configurações do Azahar não foram encontradas: inicie o Azahar uma vez, feche-o e inicie o pa3ds novamente
# The folder picker's title, read out with it, asking for a portable Azahar's folder, and again
# after a folder that is not one.
azahar-folder-ask = As configurações do Azahar não foram encontradas. Escolha a pasta que contém azahar.exe ou cancele se o Azahar estiver instalado
azahar-folder-again = { $problem }, escolha outra pasta ou cancele
azahar-folder-no-exe = { $folder } não contém azahar.exe
azahar-folder-not-portable = { $folder } não contém uma pasta user ao lado de azahar.exe; portanto, este Azahar mantém suas configurações em AppData

## What a thing on the map is, where neither the game nor a name says

# Each kind is said as the thing's name where it has none: "door, 3 north". The game's own word
# for a kind comes first where it has one ("PC"), and so do the use tiles and furniture of each
# game's `sprites.ftl`.
kind-door = porta
kind-way-out = saída
# The way off Coumarine Gym's top level, walked onto east, which drops the player to the
# ground (spike 250).
kind-way-down = descida
# Dewford Gym's belts (spike 132), and each way onto one of the Poké Ball Factory's (spike 259).
kind-conveyor-belt = esteira transportadora
kind-switch = interruptor
# Snowbelle City Gym's four switches, each by the colour of the platform it stands at the end
# of: the game names none of them (x_eighth_gym).
kind-pink-switch = interruptor rosa
kind-blue-switch = interruptor azul
kind-yellow-switch = interruptor amarelo
kind-green-switch = interruptor verde
kind-warp = teletransporte
kind-path = caminho
# An edge, where a zone's ground runs on into the next, is said as a path is: the player
# walks on that way into somewhere else either way (ADR-0042).
kind-edge = caminho
kind-stairs = escadas
kind-stairs-up = escadas para cima
kind-stairs-down = escadas para baixo
# A warp walked through on a level with where it leads (spike 159).
kind-passage = passagem
kind-entrance = entrada
kind-teleporter = teletransportador
kind-elevator = elevador
kind-sign = placa
kind-flag = bandeira
kind-object = objeto
kind-person = pessoa
kind-item-ball = Pokébola de item
# What the Dowsing Machine finds, listed under the hidden items setting.
kind-hidden-item = item oculto
kind-barrier = barreira
kind-hole = buraco
kind-dive-spot = ponto de mergulho
kind-current = corrente
# Under obstacles: a patch of the water Surf goes onto, at its edge nearest the player, and a waterfall.
kind-water = água
kind-waterfall = cascata
# An arrow tile in Lysandre Labs, by the way it pushes the player (spike 265).
kind-arrow-east = seta para leste
kind-arrow-west = seta para oeste
kind-arrow-north = seta para norte
kind-arrow-south = seta para sul
kind-flat-ground = terreno plano
# Where one of Lumiose's streets ends on ground walked on the grid, as its plazas are (spike 251).
kind-open-ground = terreno aberto
# The small square in each of Prism Tower's quiz rooms that asks Bonnie's question, and asks it again (spike 252).
kind-quiz-panel = painel de perguntas
# A run of the blue spots a climbing wall is climbed from, and one on a ledge at its side, where
# the climber steps off it: the Gym's guide says "those blue spots" (spike 245).
kind-blue-spot = ponto azul
kind-wall-ledge = beirada da parede
# An end of one of Coumarine Gym's vines, by what its ride does from there: up a level, down
# one, or across a gap on one (spike 250).
kind-vine-up = trepadeira para subir
kind-vine-down = trepadeira para descer
kind-swinging-vine = trepadeira para se balançar
# Where Shalour Gym's leader comes out to meet the player, at the centre's edges (spike 247).
kind-gym-leader-spot = local da líder do ginásio
# The four places Shauna waits at in the hedge maze of Parfum Palace's garden, each with what it
# is by: the maze is hedges alone, so its paths are the only landmarks (spike 292).
kind-north-waiting-spot = ponto de espera norte, junto ao callejón sem saída
kind-south-waiting-spot = ponto de espera sul, junto à entrada do laberinto
kind-east-waiting-spot = ponto de espera este, extremo este do caminho central
kind-west-waiting-spot = ponto de espera oeste, extremo oeste do caminho central
# What to do next to corner the Furfrou there, listed with the spots at the cell to walk to.
furfrou-wait = seguinte passo, { $shauna } espera aqui
furfrou-fetch = seguinte passo, fala com { $shauna } pára que siga você
furfrou-chase = seguinte passo, caminha até aqui e { $furfrou } foge
# The line across the path that sends it the wrong way while that step is to walk to it: a way
# P finds goes round this.
furfrou-keep-off = não calque aqui, { $furfrou } se escapa desde aqui
furfrou-leave = seguinte passo, sal do laberinto por aqui
furfrou-enter = seguinte passo, volta a entrar no laberinto
# The machine in the Team Flare Secret HQ's deepest room that holds the Legendary Pokémon,
# listed where the player walks up to it.
kind-machine = máquina
kind-slope = declive
kind-bumpy-slope = ladeira irregular
kind-rail = trilho
# Sootopolis Gym's rooms of thin ice, by where the way over each comes out (spike 167).
kind-ice = gelo
# What the Secret Base's decorating cursor is on, where no decoration is (spike 154).
kind-blank = vazio
kind-wall = parede
kind-crumbled-cliff = penhasco desmoronado

## Battle

# Each side's Pokémon, its name and gender sign, its level, and its HP: yours as the game shows it,
# "20/20", the enemy's as a share of its bar, since a bar is all the game shows (ADR-0015).
battle-battler = { $name } L{ $level } { $hp }
battle-share = { $percent }%
battle-party = { $count } Pokémon

## Scenes

# Who a scene's description is said as, named as a speaker is when it takes over from whoever
# spoke last: "Narration: Groudon rises."
narration = Narração

# The Y button's menu: a way of the circle pad or D-pad and the key item it uses, "up Mach Bike".
registered-slot = { $way } { $item }
registered-up = acima
registered-right = direita
registered-down = abaixo
registered-left = esquerda

# An item carried in the Bag's own sort, and where it would land: "moving Pearl, between Macho Brace and Icy Rock".
bag-moving = movendo { $item }
bag-between = entre { $above } e { $below }
bag-above = em cima de { $below }
bag-below = embaixo de { $above }

o-power-energy = energia { $count } de 10
o-power-regen = taxa de recuperação { $rate }
pss-no-offer = nenhuma oferta
pss-no-team = nenhuma equipe exibida
no-timer = sem cronômetro
shiny-pokemon = { $name } brilhante
window-copy-download = Copiar &link para baixar
window-download-copied = O link para baixar a versão mais recente do pa3ds foi copiado para a área de transferência: { $link }
window-download-not-copied = Não foi possível copiar o link para baixar a versão mais recente do pa3ds. Aqui está o link: { $link }
azahar-too-old = Este Azahar está na versão { $build }. O pa3ds precisa do Azahar { $minimum } ou posterior.

how-rough-ground = terreno acidentado
how-dismount = desmonte
p-through = passe por { $thing }
p-then-interact = depois interaja
p-face = vire para { $way }, { $then }
p-too-long = nenhum caminho encontrado a tempo
setting-pa3ds-navigation-search_in_background = Buscar em segundo plano
setting-pa3ds-navigation-search_in_background-about = Enquanto P procura um caminho longo, continue ouvindo os textos e menus do jogo e usando os atalhos. Dois tons se repetem até sair a resposta. Com a opção desligada, o pa3ds espera em silêncio, o que pode acelerar a busca. Em ambos os casos, a busca termina após 10 segundos.
setting-pa3ds-finder-feedback = Avisos automáticos do Poké Finder
setting-pa3ds-finder-feedback-about = Escolha o que ouvir no Poké Finder de Sun e Moon sem pressionar uma tecla. A fala indica para onde a câmera aponta quando você para de girá-la e onde os Pokémon estão ao se moverem. Os tons guiam até o primeiro Pokémon e aceleram quando ele fica na mira. Escolha fala, tons, ambos ou desligado. Os atalhos funcionam em todos os modos e permitem ligar ou desligar os tons.
setting-pa3ds-finder-feedback-both = Fala e tons
setting-pa3ds-finder-feedback-speech = Fala
setting-pa3ds-finder-feedback-tones = Tons
setting-pa3ds-finder-feedback-off = Desligado
setting-pa3ds-finder-directions = Direções do Poké Finder
setting-pa3ds-finder-directions-about = Indica para onde a câmera aponta e onde está o Pokémon. Em graus, por exemplo, "virado para 135, olhando 20 para baixo" e "Gengar 40 à esquerda, 30 para baixo". Na bússola, por exemplo, "virado para sudeste, olhando para baixo" e "Gengar ao sul, olhando para baixo".
setting-pa3ds-finder-directions-degrees = Graus
setting-pa3ds-finder-directions-compass = Direções da bússola
settings-page-finder = Poké Finder
kind-dropped-item = item caído
kind-gap = passagem estreita

page-placed = { $sign }, { $row ->
        [top] em cima
       *[bottom] embaixo
    } { $side ->
        [left] esquerda
        [middle] centro
       *[right] direita
    }

berry-picker-chances = { $count ->
    [one] resta { $count } chance
   *[other] restam { $count } chances
}

setting-pa3ds-ui-credits_names = Nomes nos créditos

setting-pa3ds-ui-credits_names-about = Lê os nomes da equipe nos créditos. O texto omitido fica em um arquivo na pasta user/credits do pa3ds.

setting-pa3ds-ui-credits_song = Palavras da canção nos créditos de X e Y

setting-pa3ds-ui-credits_song-about = Nos créditos de X e Y, escolha ouvir o texto da canção no seu idioma, em todos os idiomas que aparecem na tela ou em nenhum.

setting-pa3ds-ui-credits_song-own = Na sua língua

setting-pa3ds-ui-credits_song-all = Em todas as línguas

setting-pa3ds-ui-credits_song-off = Desligado

setting-pa3ds-mantine_surf-feedback = Avisos automáticos do Mantine Surf

setting-pa3ds-mantine_surf-feedback-about = Escolha entre fala, tons, ambos ou nenhum. A fala anuncia manobras, pontuação, velocidade, altura das ondas e obstáculos. Os tons acompanham a altura do Mantine na onda e aceleram quando você pode ganhar velocidade ou ainda tem tempo para girar. Os atalhos e a leitura do resultado funcionam em todas as opções.

setting-pa3ds-mantine_surf-feedback-both = Fala e tons

setting-pa3ds-mantine_surf-feedback-speech = Fala

setting-pa3ds-mantine_surf-feedback-tones = Tons

setting-pa3ds-mantine_surf-feedback-off = Desligado

setting-pa3ds-extras-trainer_names = Nomes dos treinadores

setting-pa3ds-extras-trainer_names-about = Anuncia a classe e o nome do treinador no mapa. Por padrão, o nome só aparece quando a batalha começa.

setting-pa3ds-extras-puzzle_aid = Ajuda com quebra-cabeças

setting-pa3ds-extras-puzzle_aid-about = Anuncia o próximo passo para encurralar Furfrou no jardim do Palácio Parfum em X e Y. No desafio de Sophocles em Ultra Sun e Ultra Moon, R indica quais botões pressionar.

settings-page-mantine-surf = Mantine Surf

pokemon-form = { $form } { $name }
