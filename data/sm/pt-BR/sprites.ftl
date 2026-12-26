### What to call the people and things on Sun and Moon's maps that the ROM's own rules leave unnamed.
###
### A key is the model a person is drawn as, model n file n of a/1/9/6 (findings, spike
### 291). A name is looked for in order: what the player has called them, then what the
### game itself calls them, out of the player's own ROM (`sm.gametext`), and only then
### this file. Each table names what the English one does, and each entry says where
### it came from: the ROM's own class and trainer names in this language, ORAS's table's
### word for townsfolk, the story text's, or pa3ds's own. Townsfolk are named by their
### look (their textures) and what they say, so their words are the least sure here.

## sprites
# The story's people, who battle never or as another model.
# Mom: model 0x21, tr0032, standing only in Route 1's zones, the player's house and its rooms, with her Meowth; the word X's table calls the player's mother in this language
sprite-0x21 = Mamãe
# Professor Kukui: model 0x5, tr0004, a lab coat, glasses and a cap, on Route 1 by his lab and at the Pokémon League, his battles drawn as 0x11b; "That's got to be Professor Kukui"
sprite-0x5 = Professor Kukui
# Lillie: model 0x2, tr0001, the white dress, the sun hat and braided blond hair; "Please, you have to help save Nebby!" on Mahalo Trail; "You can call me Lillie."
sprite-0x2 = Lylia
# Lillie: model 0x3, tr0002, her later outfit, a white top, a ponytail and a pink skirt, on Poni and at the altars
sprite-0x3 = Lylia
# The story's people the ROM names, whose look it cannot tell from a crowd's: the ROM's words
# Ilima: class 151, no trainers, every byte but its model Ilima's class 38's; pink hair, at his trial in Verdant Cavern and in Hau'oli
sprite-0x14 = Capitão Liam
# Lana: class 152, no trainers, Lana's class 44's but its model; Brooklet Hill, her trial
sprite-0x16 = Capitão Nereida
# Kiawe: class 43, Kiawe the one trainer; Wela Volcano Park, Paniola
sprite-0x15 = Capitão Kiawe
# Mallow: class 45, Mallow the one trainer; Lush Jungle, her trial
sprite-0x17 = Capitão Lulú
# Sophocles: class 142, Sophocles the one trainer; Hokulani Observatory
sprite-0x18 = Capitão Chris
# Mina: class 153, Mina the one trainer; Poni Gauntlet, Vast Poni Canyon
sprite-0x1a = Capitão Rika
# Nanu: class 50, no trainers, Nanu's class 141's but its model; Po Town, Malie, the altars
sprite-0x1d = Kahuna Denio
# Lusamine: class 71, Lusamine the one trainer; Aether Paradise, the altars
sprite-0x7 = Presidenta Æther Samina
# Guzma: class 140, Guzma the one trainer; Hau'oli, Route 2
sprite-0xf = Chefe do Team Skull Guzmán
# Plumeria: class 79, Plumeria the one trainer; Route 13
sprite-0x11 = Comandante Skull Francine
# Ryuki: class 143, Ryuki the one trainer
sprite-0x20 = Olano
# Red: class 83, Red the one trainer; the Battle Tree
sprite-0x24 = Vermelho
# Blue: class 84, Blue the one trainer; the Battle Tree
sprite-0x25 = Azul
# Sina: class 166, Sina the one trainer; Heahea, Route 16
sprite-0x27 = Sina
# Anabel: class 171, Anabel the one trainer; Routes 2, 8 and 13, beside Looker
sprite-0x2a = Destra
# The Royal: class 92, The Royal the one trainer; the Battle Royal Dome
sprite-0x2e = Royale
# Looks many share: the ROM's word for the class
# Trial Guide: class 42, the Trial Guide Ben its one trainer, but standing at every island's trials
sprite-0x6b = Ayudante de Prova
# Bellhop: class 55, the Bellhop Jody its one trainer, but in both hotels
sprite-0x60 = Botões
# Firefighter: class 56, the Firefighter Alex its one trainer, but in Heahea, Malie and Route 13
sprite-0x61 = Bombeiro
# Worker: class 58's word: a uniform; "we've compacted the soil with a good Bulldoze", the roads City Hall keeps
sprite-0x3f = Funcionário
# Police Officer: class 52's word: a police uniform and a riding helmet; "I can patrol even the peak of a mountain"
sprite-0xbb = Polícia
# Townsfolk, by their look and their words: ORAS's table's word
# Clerk: a blue uniform shirt; the shops', the mall's and the ferry terminals' staff
sprite-0x40 = Dependente
# Receptionist: a dark suit and tie; "Welcome to the mall!", the hotel's, the Battle Royal Dome's
sprite-0x41 = Recepcionista
# Old man: white hair, a lined forehead; "Opening a window lets night come creeping in"
sprite-0x3d = Idoso
# Old man: grey hair and a moustache; Iki Town's talk of "Old Hala"
sprite-0x102 = Idoso
# Old woman: grey hair in a bun, a lined forehead; "Time to lend a hand, Meowth!"
sprite-0x3e = Idosa
# Woman: long brown hair, pink; "Our family is growing!"
sprite-0x36 = Mulher
# Woman: long brown hair, red and pink; "Welcome to the Alola tourist bureau!"
sprite-0x37 = Mulher
# Woman: brown hair, a pink cardigan; "But, honey, I heard you can fish up..."
sprite-0x38 = Mulher
# Woman: "My son had his hair styled like a Pikipek", "that hubby of mine!"
sprite-0x3b = Mulher
# Young woman: dark hair, a skirt; "It takes an adult to appreciate both the bitter and the sweet"
sprite-0x34 = Mulher jovem
# Young man: a light blue shirt; "My little brother...", "We're going to get married!"
sprite-0x35 = Jovem
# Young man: 0x35's clothes and a riding helmet, on Route 2
sprite-0x8a = Jovem
# Young man: "Everyone who works on the ranch loves a good Pokémon battle!"
sprite-0x33 = Jovem
# Man: a flowered shirt; "When I see her roughhousing with my little girl"
sprite-0x3a = Homem
# Man: 0x3a's clothes and a riding helmet, in Hau'oli Cemetery
sprite-0xc5 = Homem
# Man: a cap; "My house is overrun with kids and Pokémon"
sprite-0x39 = Homem
# Middle-aged man: "I'd love to perform my best song up on stage someday", "Welcome to Malie City!"
sprite-0x3c = Homem de média idade
# Man in sunglasses: sunglasses, a flowered shirt and a watch
sprite-0x23 = Homem com gafas de sol
# Little boy: a red cap; "Granny! Please! You've gotta buy me a Masked Royal mask!"
sprite-0x31 = Menino
# Little boy: 0x31's look; "I just got a Mewtwo through Wonder Trade!!!"
sprite-0x138 = Menino
# Little boy: spiky blond hair, sandals; "Wow! A Trainer!", "Pokémon are in space, too? Wow!"
sprite-0x30 = Menino
# Little boy: a cap; "I wanna get carried around in Pelipper's beak, too!"
sprite-0x32 = Menino
# Little boy: 0x32's look; "I really want your Psyduck! Come on, let's trade again!"
sprite-0x139 = Menino
# Little boy: 0x32's look and a riding helmet, in Heahea
sprite-0xb9 = Menino
# Others the ROM never names
# Wicke: purple hair; only at Aether Paradise; "My name is Wicke." (the story text's name in each language)
sprite-0xa = Zyra
# Looker: a trench coat; Routes 2, 8 and 13, Seafolk Village, Aether Paradise, beside Anabel; "Mr. Looker?" (the story text's name in each language)
sprite-0x26 = Handsome
# Café owner: a striped shirt and an apron, one in every Pokémon Center: "Welcome to the Pokémon Center Café!"; pa3ds's own words
sprite-0xb8 = Dono da cafeteria
# car: tr1000, a red car, three in Iki Town; pa3ds's own words
sprite-0xc8 = Poké Bola
furniture-0x13b2 = televisão
furniture-0x142d = árvore de Frutas

furniture-0x7a80 = toca
furniture-0x7a81 = toca
furniture-0x7a82 = toca
furniture-0x7a83 = toca
furniture-0x7a84 = toca
model-0xb = rocha resistente
model-0xc = rocha resistente
model-0xd = rocha resistente
model-0xe = rocha resistente
model-0xcb = pedregulho pesado
model-0x22 = Núcleo de Zygarde
model-0x23 = Célula de Zygarde
model-0x27 = Totem Sticker
model-0x10027 = Totem Sticker
place-0x35-furniture-1376270 = cerca
place-0x3e-furniture-1376270 = cerca
place-0x18-furniture-3932189 = túnel
place-0x18-furniture-4063254 = túnel
place-0x21-furniture-3932189 = túnel
place-0x21-furniture-4063254 = túnel
place-0x98-warp-1376419 = cerca viva
place-0xb0-warp-1376419 = cerca viva
place-0xc0-furniture-2490434 = esteira
place-0xc0-furniture-917560 = carrinho de compras
place-0xc0-furniture-3473440 = bonecos
place-0xc0-furniture-2228249 = fechadura

furniture-0x154a = sala de montagem

furniture-0x154b = sala de montagem

furniture-0x154c = sala de montagem

furniture-0x154d = sala de montagem

furniture-0x154e = sala de montagem

furniture-0xc6ad = Estátua

furniture-0xc6c1 = Estátua

furniture-0xc6d5 = Estátua

furniture-0xc789 = Estátua

furniture-0x972e = botão de rotação noroeste

furniture-0x972f = botão de rotação nordeste

furniture-0x9730 = botão de rotação sudoeste

furniture-0x9731 = botão de rotação sudeste

model-0xcc = grande rocha pesada

model-0x20 = brilho

place-0xdb-furniture-131106 = Porta da câmara de combate

place-0xdb-furniture-1703936 = Porta da câmara Rock

place-0xdb-furniture-4456448 = Porta para a câmara fantasma

place-0xdb-furniture-6094882 = Porta da câmara voadora

place-0xe0-furniture-2752539 = Trono

place-0x100-furniture-2752539 = Trono

place-0xf5-furniture-917510 = Pinger
