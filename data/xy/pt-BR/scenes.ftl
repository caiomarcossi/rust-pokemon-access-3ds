### What X and Y show without words, in pa3ds's own words, a beat at a time, said under [pa3ds.ui]
### descriptions. When each is said is `../scenes.toml`'s, every language's; a beat is found here
### by its id there (ADR-0040). A beat this language has no words for is said in English's.
###
### A name the game shows is never written here: `{ POKEMON(716) }` is the game's own word out of
### the player's ROM, as are `{ ITEM(4) }` and the game's own name, `{ GAME() }`. Words drawn as a
### picture no line holds are the picture's words in `pictures.ftl`, `{ PICTURE("push_start") }`.
###
### Each scene was described from pictures of a replay; the comments say which, and what the
### game shows around it.

# X's title screen, from boot (x_intro_and_title_screen). The prompt is a picture with no line in
# the game's text, said as `pictures.ftl` calls it; the logo is the game's name, as its ROM calls
# it. The bottom screen plays a reel of its own under the logo, Xerneas and then the journey.
x-title-light = A tela de título. No escuro, uma pequena luz azul brilha e cresce, se transforma em uma cruz brilhante de luz e explode em faíscas.
x-title-emblem = Uma grande letra X fica escura contra um feixe de luz branca e verde, seus braços ramificando-se como chifres e tornando-se azul profundo.
x-title-logo = A vista corre para a luz. O logotipo Pokémon brilha sobre a luz azul-petróleo rodopiante e o X azul aparece ao lado dele.
x-title = O logotipo diz { GAME() }. Na parte inferior, piscando: { PICTURE("push_start") }.
x-title-xerneas = Na tela inferior, { POKEMON(716) } está em uma floresta enevoada sob raios de sol: um cervo alto, azul e preto, com pernas longas e finas, seus grandes chifres brilhando em todas as cores do arco-íris. A visão circula lentamente em torno de sua cabeça, suas pernas e chifres bem abertos.
x-title-riding = Depois cenas de uma viagem. Uma garota com um chapéu vermelho anda de { POKEMON(672) } ao longo de um caminho de terra cercado e por saliências gramadas, e um menino com um boné vermelho anda de { POKEMON(111) } sobre terreno rochoso entre pedras.
x-title-city = Um arco branco com um emblema dourado e uma alta torre branca de treliça de aço que se estende até o céu. Uma garota de boina vermelha caminha por uma ampla avenida arborizada e altos prédios de pedra em direção à torre. Depois, uma longa avenida arborizada leva a um palácio.
x-title-amie = { POKEMON(255) }, { POKEMON(25) } e { POKEMON(700) } sorriem em um céu brilhante. Em um gramado ensolarado, { POKEMON(700) } dança, um { POKEMON(667) } mastiga uma guloseima rosa, uma mão acaricia um { POKEMON(694) } e corações flutuam.
x-title-skates = O menino, de patins, serpenteia entre cones laranja em uma quadra, desliza ao longo de um corrimão por entre as árvores e desliza por um caminho à beira da água.
x-title-hats = A menina gira em um anel de notas musicais douradas e depois mostra chapéus: um branco com óculos escuros na aba, um boné branco com uma flor amarela, um boné rosa e azul.
x-title-flight = O menino está na areia sob raios de luz azul enquanto penas brancas passam. Uma forma alada escura desce e ele sobe para o céu. Um flash de branco.
x-title-credit = { POKEMON(716) } está novamente na floresta enevoada e as palavras desaparecem abaixo dela: { PICTURE("presented_by") } { PICTURE("gf_logo") }.

# Its film, when the title screen is left alone for a minute: quick cuts of battles.
x-movie-ball = Um { ITEM(4) } forma um arco em um céu azul e { POKEMON(650) } irrompe em um campo gramado.
x-movie-starters = { POKEMON(653) }, { POKEMON(650) } e { POKEMON(656) } aparecem lado a lado.
x-movie-fire = { POKEMON(650) } ataca com um turbilhão de folhas verdes em { POKEMON(653) }, que responde com uma explosão de fogo que preenche a tela.
x-movie-water = { POKEMON(656) } lança uma bola de água que cai sobre { POKEMON(653) }.
x-movie-flashes = Flashes rápidos: { POKEMON(697) } rugindo quando uma explosão o atinge, { POKEMON(668) } em uma inundação de luz branca, um { POKEMON(694) } brilhando em um bando de pássaros brancos.
x-movie-charizard = No escuro, um { POKEMON(6) } preto com chamas azuis na boca abre suas asas em um palco rochoso sob um holofote. Um { POKEMON(150) } pálido e de ombros largos reúne uma esfera azul brilhante e { POKEMON(6) } atinge-a através da luz amarela. Tudo fica escuro.

# Y's title screen (y_intro_and_title_screen): X's to the frame, with Yveltal for Xerneas and a
# red Y for the blue X; the journey between them is the same.
y-title-light = A tela de título. No escuro, uma pequena luz vermelha brilha e depois explode em um flash de luz rosa e vermelha.
y-title-emblem = Uma grande letra Y fica escura contra um feixe de luz branca, seus braços abertos como asas irregulares e fica vermelho.
y-title-logo = A vista corre para a luz. O logotipo Pokémon brilha sobre as nuvens rodopiantes e o Y vermelho surge ao lado dele.
y-title = { x-title }
y-title-yveltal = Na tela inferior, { POKEMON(717) } desliza entre nuvens em um céu roxo: um enorme pássaro vermelho e preto com asas largas e irregulares e cauda longa. A visão circunda suas asas, suas garras e sua cabeça afiada com um olho azul.
y-title-riding = { x-title-riding }
y-title-city = { x-title-city }
y-title-amie = { x-title-amie }
y-title-skates = { x-title-skates }
y-title-hats = { x-title-hats }
y-title-flight = { x-title-flight }
y-title-credit = { POKEMON(717) } gira entre as nuvens novamente, e as palavras desaparecem abaixo dele: { PICTURE("presented_by") } { PICTURE("gf_logo") }.

# Its film: X's, with Charizard and Mewtwo in other forms.
y-movie-ball = { x-movie-ball }
y-movie-starters = { x-movie-starters }
y-movie-fire = { x-movie-fire }
y-movie-water = { x-movie-water }
y-movie-flashes = { x-movie-flashes }
y-movie-charizard = No escuro, um { POKEMON(6) } laranja com chifres e asas largas está em um palco rochoso sob um holofote. Um { POKEMON(150) } esguio e pálido com uma cauda longa reúne uma esfera azul brilhante e { POKEMON(6) } atinge-a através da luz amarela. Tudo fica escuro.

# Prism Tower's quiz rooms, from the rig's own run through the Gym (spike 252): the picture each
# question shows for a few seconds before it is asked, never named, and the booths at the back.
prism-quiz-1 = Antes da pergunta, uma forma preta em uma moldura branca: uma criatura pequena em duas pernas, com duas orelhas longas e pontudas e uma cauda dobrada em zigue-zague como um raio.
prism-quiz-2 = Antes da pergunta, uma forma preta em uma moldura branca: um pequeno pássaro redondo sobre duas pernas finas, com bico curto e pontudo e uma cauda de penas longas aberta em leque atrás dele.
prism-quiz-3 = Antes da pergunta, uma forma preta em uma moldura branca: um pequeno macaco em duas pernas, com grandes orelhas redondas e uma cauda fina curvada na ponta. Um tufo liso sobe da cabeça e se curva para trás em uma longa onda arredondada.
prism-quiz-4 = Antes da pergunta, três borboletas pretas, uma após a outra. A primeira: corpo roliço, cabeça redonda com duas antenas longas curvadas nas pontas e asas arredondadas. A segunda, vista de frente: asas largas com bordas onduladas e recortadas, com as pontas do par superior afiadas. A terceira: uma mariposa com as asas abertas, largas e planas, entalhadas nas pontas, dois chifres curtos e uma franja sob o corpo.
prism-booths-1 = Ao fundo há três cabines, cada uma com um treinador, e números grandes acima delas: 1 à esquerda, 2 no centro e 3 à direita.
prism-booths-2 = { prism-booths-1 }
prism-booths-3 = { prism-booths-1 }
prism-booths-4 = { prism-booths-1 }

# AZ's story in Lysandre Labs (x_az_flashback): painted pictures under the game's own captions,
# which say it is a man and a Pokémon; neither is named, as the captions name neither.
az-shore = A história é contada em imagens semelhantes a pinturas antigas, em tons de marrom e dourado. Uma terra ampla e vazia de areia e vegetação rasteira se estende sob um céu nublado, com altos penhascos vermelhos surgindo na extremidade enquanto o sol aparece atrás deles.
az-friend = Um homem de longos cabelos escuros e um pano amarrado na cabeça estende a mão. Sobre ela está um pequeno Pokémon pálido, erguendo uma flor escura em uma haste comprida, mais alta do que ele.
az-war = Fogo e fumaça. Pokémon de todos os formatos avançam e entram em confronto, feixes de luz cruzam o céu e faíscas voam.
az-war-flies = No alto, em meio à fumaça, um pequeno Pokémon voa entre os combatentes, cercado por explosões de raios e fogo. A batalha desaparece na escuridão e entre brasas flutuantes.
az-box = O homem está sentado, curvado sob um manto escuro, com os longos cabelos caindo sobre o rosto. Ao lado dele há uma pequena caixa de seis lados, com bordas douradas e padrões entalhados.
az-bud = A visão se aproxima da caixa. Dentro dela está a flor do Pokémon, fechada em um botão escuro e brilhante sobre uma haste vermelha com folhas vermelhas e finas.
az-spire = Uma alta torre verde se ergue em um céu em chamas, com um anel próximo ao topo, onde está uma pequena figura encapuzada.
az-revived = Em uma explosão de luz e estrelas, o pequeno Pokémon se ergue sobre três pontas de cristal claro, enquanto o homem, uma forma escura abaixo, estende a mão em sua direção.
az-flower = Um clarão. O Pokémon flutua entre as estrelas, vivo, com sua flor novamente aberta acima dele, pétalas escuras contornadas de vermelho.
az-night = Noite. No alto de uma colina, sob galhos nus, o homem está sozinho, com seu longo manto soprando ao vento enquanto brasas passam flutuando.
az-light = Ao lado dele, uma luz verde e fria se acende intensamente: uma esfera brilhante, acolhida por grandes pétalas claras como uma flor de cristal.
az-blast = Um clarão. O homem lança o braço para a frente, com o manto esvoaçando, enquanto uma imensa coluna de luz branca irrompe da flor de cristal.
az-beam = Vista do alto, a terra se curva sob um céu vermelho-escuro repleto de estrelas. A luz dispara para cima, se curva e mergulha de volta, atingindo a terra em um redemoinho azul e roxo. Tudo fica branco.
az-leaves = Folhas secas caem lentamente através do branco.
az-alone = De perto, o pequeno Pokémon segura a haste de sua flor, sozinho, com a cabeça baixa e os olhos voltados para o chão.
az-stones = A imagem se dissolve em branco. Através da névoa, grandes pedras cinzentas em forma de Pokémon agachados ficam dos dois lados de um portal baixo de pedra. Feixes de luz pálida descem, e folhas secas flutuam. Escuridão.

# The ultimate weapon activated, from Lysandre Labs (x_activate_weapon): the monitor's picture of
# the town, then the town itself.
weapon-monitor = No monitor, em uma imagem verde e granulada, aparece { PLACE(52) } vista bem do alto: um círculo de casas em torno de um caminho circular e três pedras verticais no centro.
weapon-stones = Em seguida aparece a própria cidade, sob pesadas nuvens cinzentas de tempestade. A visão gira ao redor das três pedras altas e cobertas de musgo.
weapon-sink = As pedras desapareceram, afundadas no chão. Restam apenas buracos escuros, dos quais sobe poeira.
weapon-dust = O chão explode. Uma enorme nuvem de poeira marrom se ergue e avança sobre a cidade.
weapon-spike = As casas se inclinam quando a terra se levanta, e a ponta de um imenso espinho de cristal dispara para o céu, lançando pedras.
weapon-rocks = Pedras chovem sobre a cidade, atingindo os caminhos e caindo junto às cercas.
weapon-bud = Entre as casas surge um enorme botão de cristal transparente, cintilando como uma bolha de sabão, sobre uma haste vermelho-escura. Ele continua subindo além dos telhados e entra nas nuvens.
weapon-above = Visto do alto, o botão ergue sua ponta muito acima da cidade.
weapon-beam = Escuridão. Um feixe de luz azul desce para dentro do botão, e suas pétalas de cristal brilham.
weapon-bloom = Sob uma luz roxa, anéis luminosos se espalham ao redor dele, e o botão se abre: suas pétalas se desdobram em uma enorme flor de cristal em forma de estrela, com uma esfera azul brilhando no centro.
weapon-canopy = Vista de baixo, a flor se estende amplamente sobre a cidade como uma cobertura, sustentada por sua fina haste vermelha.
weapon-heart = Perto das pétalas, sobre as pedras quebradas e as casas, a esfera azul no centro da flor brilha e solta fumaça.
weapon-over-town = Vista do alto, a flor de cristal está aberta sobre toda a cidade. A imagem se dissolve na escuridão.
# Y's, the same until the beam: its light pink and red, and a red spike at the flower's heart.
y-weapon-monitor = { weapon-monitor }
y-weapon-stones = { weapon-stones }
y-weapon-sink = { weapon-sink }
y-weapon-dust = { weapon-dust }
y-weapon-spike = { weapon-spike }
y-weapon-rocks = { weapon-rocks }
y-weapon-bud = { weapon-bud }
y-weapon-above = { weapon-above }
y-weapon-canopy = { weapon-canopy }
y-weapon-beam = Escuridão. Um feixe de luz rosa desce para dentro do botão, e suas pétalas de cristal brilham.
y-weapon-bloom = Sob uma luz rosa, anéis luminosos se espalham ao redor dele, e o botão se abre: suas pétalas se desdobram em uma enorme flor de cristal em forma de estrela, brilhando no centro.
y-weapon-heart = Perto das pétalas, sobre as pedras quebradas e as casas, um alto espinho vermelho e brilhante se ergue no centro da flor, afinando até a ponta e envolto em fumaça.
y-weapon-over-town = Vista do alto, a flor de cristal está aberta sobre toda a cidade, com o espinho vermelho no centro. A imagem se dissolve na escuridão.

# Xerneas waking in the Team Flare Secret HQ (x_legend_wakening_boss): the tree in its cage of
# red pipes, until its battle.
xerneas-walk = Um clarão branco. Perto de suas botas, você caminha lentamente até a máquina.
xerneas-look = Você olha para cima, com os olhos arregalados.
xerneas-light = Uma luz roxa se acende ao redor da árvore branca dentro da jaula de tubos vermelhos brilhantes.
xerneas-sphere = Feixes de luz azul percorrem a árvore, e uma esfera luminosa se forma ao redor dela enquanto faíscas circulam.
xerneas-white = A árvore brilha em rosa e branco, cada vez mais intensamente, até tudo ficar branco. Uma enorme joia rosa reluz dentro da jaula.
xerneas-stands = No lugar da árvore está { POKEMON(716) }: um cervo alto, com corpo azul, longas pernas escuras e galhadas claras e sem cor.
xerneas-eye = De perto, seu olho azul se abre, e faíscas de luz circulam sua cabeça.
xerneas-descends = Envolvido por uma esfera de luz azul, ele desce flutuando para fora da jaula em uma explosão branca, e suas longas pernas alcançam o chão.
xerneas-you = Você recua na escuridão, assustado.
xerneas-colours = Em um clarão de luz rosa, suas galhadas se enchem de cor: amarelo, rosa, azul e roxo, todas as cores do arco-íris.
xerneas-turns = Ele ergue a cabeça entre luzes roxas flutuantes e se vira para olhar você do outro lado da sala.
xerneas-gaze = De perto, seus olhos azuis olham para você de cima, com as galhadas coloridas bem abertas.
# Y's: a dark cocoon for the tree, and Yveltal.
yveltal-walk = Escuridão. Depois, perto de suas botas, você caminha lentamente até a máquina.
yveltal-look = { xerneas-look }
yveltal-light = Uma luz roxa se acende ao redor do casulo escuro dentro da jaula de tubos vermelhos brilhantes: cinza e preto, com marcas claras em forma de losango.
yveltal-sphere = Feixes de luz azul percorrem o casulo, e uma esfera luminosa se forma ao redor dele enquanto faíscas circulam.
yveltal-white = O casulo brilha em branco, cada vez mais intensamente, até tudo ficar branco. Uma enorme joia dourada reluz dentro da jaula.
yveltal-stands = No lugar do casulo está { POKEMON(717) }, encolhido com as asas enroladas ao redor do corpo: uma enorme ave vermelha e preta, com um colar claro no pescoço.
yveltal-eye = { xerneas-eye }
yveltal-descends = Envolvido por uma esfera de luz vermelha, ele desce flutuando para fora da jaula em uma explosão branca, com as asas bem abertas, e suas garras alcançam o chão.
yveltal-you = { xerneas-you }
yveltal-colours = Em um clarão de luz rosa, suas asas e cauda brilham em rosa intenso.
yveltal-turns = { xerneas-turns }
yveltal-gaze = De perto, seus olhos azuis olham para você de cima, com as enormes asas vermelhas bem abertas.

# The ultimate weapon fires its last, Lysandre beaten (x_legend_wakening_boss): the crystal flower
# over the town, then the town as the player arrives.
weapon-fires-flower = { PLACE(52) }, sob nuvens cinzentas de tempestade. A flor de cristal está aberta sobre as casas, e uma coluna de luz azul se ergue de seu centro.
weapon-fires-above = Vista do alto, anéis de luz se espalham ao redor da esfera azul no centro da flor, enquanto feixes luminosos sobem ao redor dela.
weapon-fires-beam = Suas pétalas se fecham ao redor da esfera brilhante, e um enorme feixe de luz azul é lançado dela para o céu.
weapon-fires-world = Muito acima, o mundo se curva lá embaixo, com nuvens brancas e terras verdes. O feixe irrompe para fora dele e entra no espaço.
weapon-fires-spark = Entre estrelas rosas e roxas, a luz segue adiante e diminui até se tornar uma pequena faísca.
weapon-fires-falls = A faísca se vira e cai como um cometa, deixando um rastro de luz azul, atravessando as nuvens em direção à flor.
weapon-fires-blast = Uma explosão de luz dourada se espalha por toda a cidade.
weapon-fires-arch = Vistos através de um arco de pedra, chamas e luz dourada rugem do outro lado.
weapon-fires-smoke = O cristal permanece brilhando entre o fogo e a fumaça que avança.
weapon-fires-sinks = Quando a poeira baixa, o cristal afunda em um poço circular no centro da cidade, até restar apenas o poço.
weapon-fires-column = Uma alta coluna de fumaça escura sobe do poço.
weapon-fires-pit = Visto do alto, o poço vazio entre as casas fica coberto por uma fumaça que se dissipa. Escuridão.
weapon-fires-arrive = Você olha para dentro do poço. Um anel de máquinas escuras cobre suas paredes, e pedras quebradas enchem o fundo. Depois, a visão recua até o caminho na borda, onde você está com todos.
# Y's: a red spike at the flower's heart, pink light for the blue, and a red blast.
y-weapon-fires-flower = { PLACE(52) }, sob nuvens cinzentas de tempestade. A flor de cristal está aberta sobre as casas, e uma coluna de luz vermelha se ergue do espinho vermelho em seu centro.
y-weapon-fires-above = Vista do alto, anéis de luz vermelha se espalham ao redor do espinho brilhante no centro da flor, enquanto feixes luminosos sobem ao redor dele.
y-weapon-fires-beam = Suas pétalas se fecham ao redor do espinho, e um enorme feixe de luz rosa é lançado dele para o céu.
y-weapon-fires-world = { weapon-fires-world }
y-weapon-fires-spark = { weapon-fires-spark }
y-weapon-fires-falls = A faísca se vira e cai como um cometa, deixando um rastro de luz rosa, atravessando as nuvens em direção à flor.
y-weapon-fires-blast = Uma explosão de luz vermelha se espalha por toda a cidade.
y-weapon-fires-arch = { weapon-fires-arch }
y-weapon-fires-smoke = { weapon-fires-smoke }
y-weapon-fires-sinks = { weapon-fires-sinks }
y-weapon-fires-column = { weapon-fires-column }
y-weapon-fires-pit = { weapon-fires-pit }
y-weapon-fires-arrive = { weapon-fires-arrive }

# The Elite Four's chambers (x_elite-fire, x_elite-water, x_elite-steel and x_elite-dragon). Each
# corridor is the same marble hall with a lift at its end, said on arriving and as the player
# steps up to the lift; the lift rises past windows of the chamber's colour. Each room plays a show
# of its own as the player arrives, then a close view of the member as the player reaches the top
# of the steps, before their first line. The chamber's name is the game's, on its banner, and
# never written here.
league-corridor-fire = Uma sala alta de carreiras de mármol pálido ao norte entre colunas soma, a uma sala de rodada com uma #programa em seu andar ringed em escuro azul, baixo uma estátua branca alta com longo torcendo armas.
league-lift-fire-1 =  Dá um passo à #programa. Uma coluna de aumentos ligeiros azuis ao redor te, e os impulsos de #programa você acima através dele.
league-lift-fire-2 = Janelas altas de rosas stained passado de deslizamento do copo como  ascende, e a luz se apaga a escuridão.
league-corridor-water = { league-corridor-fire }
league-lift-water-1 = { league-lift-fire-1 }
league-lift-water-2 = Janelas altas de azuis stained passado de deslizamento do copo como  ascende, e a luz se apaga a escuridão.
league-corridor-steel = { league-corridor-fire }
league-lift-steel-1 = { league-lift-fire-1 }
league-lift-steel-2 = Janelas altas de passado de deslizamento de copo claro como  ascende, e a luz se apaga a escuridão.
league-corridor-dragon = { league-corridor-fire }
league-lift-dragon-1 = { league-lift-fire-1 }
league-lift-dragon-2 = Janelas altas de morados stained passado de deslizamento do copo como  ascende, e a luz se apaga a escuridão.

# Malva's room, zone 0xfb.
malva-room-1 =  Está em uma #programa de rodada em uma sala escura. Seu andar é uma janela de rodada soma  de vermelho, copo amarelo e verde. Adiante, umas carreiras de tapete vermelhas acima de passos empinados a { TRAINER(269) }, dantes de uma janela alta de vermelho e ouro.
malva-room-2 = Bolas de disparar lume irrompido em qualquer lado de você, dado fora, e estoirado outra vez.
malva-room-3 = Dois pilares soma de rugido de fogo acima em qualquer lado, e os lumes corridos em todas partes a borda do andar, acendendo a laranja de sala.
malva-waits = Fecha acima, { TRAINER(269) } senta em um trono na copa dos passos, seus patas cruzaram, em copos vermelhos.

# Siebold's room, zone 0xfc.
siebold-room-1 =  Está em uma #programa de rodada em um dim salga azul. Seu andar é uma janela de rodada soma  de copo azul e morado. Em qualquer lado de você uma estrela-shaped o lavabo senta no andar, com uma corrente longa dos enlaces azuis que penduram a ele de acima. Adiante, umas carreiras de tapete azuis acima de passos empinados a { TRAINER(271) }, dantes de que duas janelas altas de copo azul.
siebold-room-2 = Os dois lavabos insurgem-se fora do andar em colunas azuis.
siebold-room-3 = Explosões de água acima fora de ambos em fontes soma, e o espray enche a sala com alvo.
siebold-room-4 =  Aclara. A sala brilha azul, e o água verte abaixo em todas partes a borda do andar como uma cascata.
siebold-waits = Fecha acima, { TRAINER(271) } estands junto a você na copa dos passos, em uma capa branca.

# Wikstrom's room, zone 0xfd.
wikstrom-room-1 =  Está em uma #programa de rodada em uma sala escura de aço. Seu andar é uma janela de rodada  de copo azul e morado, e uns aumentos de #muro escuros sumos só à frente de você.
wikstrom-room-2 = Em qualquer lado de você umas mudanças de braço de aço sumos acima fosse do andar, uma rodada azul orb conjunto em sua chefa.
wikstrom-room-3 = A luz verde centellea abaixo um seam no meio da #muro.
wikstrom-room-4 = As rupturas de #muro abaixo o seam e seu dois deslizamento de metades fora. Detrás o, aumento de passos empinados a { TRAINER(187) }, dantes de uma janela alta de copo morado.
wikstrom-waits = Os aumentos de vista sobre uma janela arqueada alta de copo morado, então tanques a { TRAINER(187) } na copa dos passos, em armadura de prata trimmed com ouro.

# Drasna's room, zone 0xfe.
drasna-room-1 =  Está em uma #programa de rodada em uma sala cheia de calima morada. Seu andar é uma janela de rodada soma  de copo azul e morado, com uma urna de osso em qualquer lado de você.
drasna-room-2 = A calima aclara. Um dragão somo de chicotes de osso pálido sobre a copa dos passos longínquos, sua chefa acima de { TRAINER(270) } e suas asas estendidas ao longo das #muro em qualquer lado.
drasna-room-3 = Os fulgores de chefa do dragão, e suas inundações ligeiras através da sala.
drasna-room-4 = Aumentos de fumaça morada de ambas urnas.
drasna-waits = Fecha acima, { TRAINER(270) } estands na copa dos passos dantes de uma janela de morado e teal copo, sorrindo, seus olhos fechados e suas mãos dobraram.

# The Radiant Chamber, zone 0xff, and the Champion's room, 0x100 (x_champion).
champion-hall = Uma salalarga, magnífica de carreiras de osso pálido ao norte através de uma neblina branca, com balcones ao longo de ambos lados acima de filas de arcos trimmed em ouro. Longe adiante, uma #programa de rodada de copo de arco íris está posta no andar dantes de um vôo de passos.
champion-lift =  Dá um passo à #programa de copo.  Ascende embaixo você em um bidón de glowing copo, e a luz branca verte abaixo de acima até que tudo é branco.
champion-room =  Está em uma sala brilhante de creme e ouro. Seu andar é uma janela de rodada soma  de copo em cada cor, estampado com flores. Adiante, além vôo a escasso de passos, uma porta alta é crowned por um vermelho de rodada e janela branca como um Poké Bola, e { TRAINER(276) } estands dantes de que o.
diantha-waits = O ligeiro dims, e os tanques de vista da janela de rodada sobre a porta a você e { TRAINER(276) }, em frente a frente.

hall-of-fame-room = Tu e eu { TRAINER(276) } a primeira etapa é a de uma máquina com uma piscina azul no topo, entre duas janelas que brilham azul.

hall-of-fame-steps = Vocês dois subem as escadas até à máquina.

hall-of-fame-balls = Uma a uma, as suas bolas Poké são colocadas nas cavernas, e todas iluminam ouro, e a bacia brilha de azul brilhante.

hall-of-fame-pokemon = Um a um, os seus Pokémon aparecem, cada um diante de um fundo de sua própria cor, como confetti de ouro cai.

hall-of-fame-you = Estás de pé com os teus Pokémon a circularem ao teu redor. { PICTURE("congra_font02") }

parade-street = Uma enorme multidão se alinea em ambos os lados de um tapete vermelho, e caem confetos. { TRAINER(327) } espera com dois assistentes em branco.

parade-stage = Vocês cinco estão em fila no palco: { TRAINER(324) }, { TRAINER(325) }- Não, não. { TRAINER(321) } e o teu rival.

parade-medal = No { TRAINER(327) }A mão aberta está com uma pequena medalha: uma torre branca como { PLACE(24) } entre um ponto azul e um vermelho, numa fita verde e branca.

parade-thanks = { TRAINER(327) } atira os braços em toda a parte e confetti cai sobre vocês cinco.

parade-az = { TRAINER(602) } está no tapete do frente do palco, enorme e rasgado, com um pacote de manchas nas costas.

parade-face = Desce do palco e fica diante dele.

floette-sky = { TRAINER(602) } no céu dourado, uma pequena forma escura desce do sol.

floette-eye = Ele olha para ele, e no seu olho amplo está o reflexo: um pequeno Pokémon branco sob uma grande flor.

floette-hands = O pequeno Pokémon flutua debaixo da sua flor, preto, com bordas vermelhas. Ele se estende com as duas mãos, e se instala nelas.

floette-kneels = Ele se enrola em joelhos e olha para ele, e ele olha para ele de suas mãos.

floette-bows = Ele inclina a cabeça sobre ela.

floette-watch = Fica e observa-os. { TRAINER(327) } vem ao teu lado.

floette-together = { TRAINER(602) } sorri para baixo em { POKEMON(670) } nas mãos dele.

floette-city = A multidão, o palco e os telhados caem abaixo, até que { PLACE(22) } mentiras espalhadas em luz dourada, com { PLACE(24) } em pé em cima dela.

floette-bird = A. { POKEMON(661) } voa pelo céu, roda e voa de perto.

credits-paper = Papel velho, manchado, como uma página de um caderno, os nomes passam por cima dele, e os desenhos vêm e vão atrás deles em tinta castanha, com notas rabiscadas em torno de cada um.

credits-ball = A. { ITEM(4) }.

credits-letter = Uma carta, selada com cera e fita.

credits-skates = { ITEM(643) }O sapato, a suela e as rodas, dobrados e depois descalços.

credits-tower = { PLACE(24) } pela água, e por um plano,

credits-flute = O { ITEM(651) }, com um protuberante bulbo redondo perto da boca, e suas partes desenhadas em torno dele.

credits-ring = A. { ITEM(696) }E ao lado dele um desenho mais próximo da pedra colocada nele.

credits-caster = A. { ITEM(641) }, abrindo e lançando um cone de luz abaixo dele, e ao lado dele um que está fechado.

credits-flower = A flor de cristal que surgiu { PLACE(52) }, os seus longos pétalas espalhados e uma esfera redonda no seu coração.

credits-ornament = Um ornamento semicírculo, com seus rolos enrolados espalhados em torno de um oval pontuoso.

credits-machine = Uma abelha, e debaixo dela uma máquina construída como uma, com asas, pernas juntas e uma cauda longa. Onde a abelha tem a cabeça, tem uma lâmpada.

credits-tree = { POKEMON(716) } quando dormia, era uma árvore alta e nua, com ramos torcidos e raízes.

credits-house = A tua casa está lá dentro. { PLACE(6) }O seu caminho entre dois postos de entrada de tijolos e a grande árvore no seu jardim.

y-credits-flower = A flor de cristal que surgiu { PLACE(52) }, as suas longas pétalas espalhadas e um alto, espinha em seu coração.

y-credits-cocoon = { POKEMON(717) } quando dormia, um casulo com três pontos como dedos, vermelho e amarelo.

the-end = Papel pálido e esmagado, e sobre ele, sobre uma linha de curling: { PICTURE("the_end_txt") }
