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

# A arma suprema é ativada, vista primeiro pelo monitor e depois na própria cidade.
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

# Xerneas desperta no quartel-general secreto da Equipe Flare.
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

# Yveltal desperta no lugar do casulo escuro.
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

# A arma suprema faz seu último disparo depois da derrota de Lysandre.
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
