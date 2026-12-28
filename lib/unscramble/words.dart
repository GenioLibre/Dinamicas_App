import 'puzzle.dart';

/// Palabras de Descífralo: sus categorías y, en cada idioma, la palabra y su
/// pista. La pista también es la frase que se lee al final.
/// El nivel sale de la cantidad de letras, así que cambia con el idioma.
typedef ScrambleEntry = (
  Set<ScrambleCategory> categories,
  Map<String, (String word, String hint)> texts,
);

const List<ScrambleEntry> scrambleEntries = [
  // ---- name ----
  (
    {ScrambleCategory.name},
    {
      'es': ('Eva', 'Madre de todos los vivientes'),
      'en': ('Eve', 'Mother of all the living'),
      'pt': ('Eva', 'Mãe de todos os viventes'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Adán', 'Formado del polvo de la tierra'),
      'en': ('Adam', 'Formed from the dust of the ground'),
      'pt': ('Adão', 'Formado do pó da terra'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Caín', 'Mató a su hermano en el campo'),
      'en': ('Cain', 'Killed his brother in the field'),
      'pt': ('Caim', 'Matou o irmão no campo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Abel', 'Dios miró con agrado su ofrenda'),
      'en': ('Abel', 'God looked with favor on his offering'),
      'pt': ('Abel', 'Deus se agradou da sua oferta'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Enoc', 'Caminó con Dios, y Dios se lo llevó'),
      'en': ('Enoch', 'Walked with God, and God took him'),
      'pt': ('Enoque', 'Andou com Deus, e Deus o levou'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Matusalén', 'Vivió 969 años'),
      'en': ('Methuselah', 'Lived 969 years'),
      'pt': ('Matusalém', 'Viveu 969 anos'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Noé', 'Construyó un arca de madera'),
      'en': ('Noah', 'Built an ark of wood'),
      'pt': ('Noé', 'Construiu uma arca de madeira'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Melquisedec', 'Rey de Salem y sacerdote'),
      'en': ('Melchizedek', 'King of Salem and priest'),
      'pt': ('Melquisedeque', 'Rei de Salém e sacerdote'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Abraham', 'Padre de muchas naciones'),
      'en': ('Abraham', 'Father of many nations'),
      'pt': ('Abraão', 'Pai de muitas nações'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Sara', 'Tuvo un hijo en su vejez'),
      'en': ('Sarah', 'Had a son in her old age'),
      'pt': ('Sara', 'Teve um filho na velhice'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Agar', 'Madre de Ismael'),
      'en': ('Hagar', 'Mother of Ishmael'),
      'pt': ('Agar', 'Mãe de Ismael'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Ismael', 'Su nombre significa: Dios oye'),
      'en': ('Ishmael', 'His name means: God hears'),
      'pt': ('Ismael', 'Seu nome significa: Deus ouve'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Isaac', 'Su padre lo puso sobre el altar'),
      'en': ('Isaac', 'His father laid him on the altar'),
      'pt': ('Isaque', 'Seu pai o colocou sobre o altar'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Rebeca', 'Dio agua a los camellos'),
      'en': ('Rebekah', 'Drew water for the camels'),
      'pt': ('Rebeca', 'Deu água aos camelos'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Esaú', 'Vendió su primogenitura por comida'),
      'en': ('Esau', 'Sold his birthright for a meal'),
      'pt': ('Esaú', 'Vendeu sua primogenitura por comida'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jacob', 'Soñó con una escalera al cielo'),
      'en': ('Jacob', 'Dreamed of a ladder to heaven'),
      'pt': ('Jacó', 'Sonhou com uma escada até o céu'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Raquel', 'Jacob trabajó siete años por ella'),
      'en': ('Rachel', 'Jacob worked seven years for her'),
      'pt': ('Raquel', 'Jacó trabalhou sete anos por ela'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('José', 'Su padre le hizo una túnica especial'),
      'en': ('Joseph', 'His father made him a special robe'),
      'pt': ('José', 'Seu pai lhe fez uma túnica especial'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Benjamín', 'El hijo menor de Jacob'),
      'en': ('Benjamin', "Jacob's youngest son"),
      'pt': ('Benjamim', 'O filho mais novo de Jacó'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Moisés', 'Dios lo llamó desde una zarza'),
      'en': ('Moses', 'God called him from a bush'),
      'pt': ('Moisés', 'Deus o chamou de uma sarça'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Aarón', 'Habló por su hermano ante el pueblo'),
      'en': ('Aaron', 'Spoke for his brother to the people'),
      'pt': ('Arão', 'Falou pelo irmão diante do povo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Miriam', 'Danzó con un pandero tras cruzar el mar'),
      'en': ('Miriam', 'Danced with a tambourine after the sea'),
      'pt': ('Miriã', 'Dançou com um tamborim após o mar'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Caleb', 'Espía que siguió fielmente a Dios'),
      'en': ('Caleb', 'Spy who followed God faithfully'),
      'pt': ('Calebe', 'Espia que seguiu a Deus fielmente'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Josué', 'Guió al pueblo después de Moisés'),
      'en': ('Joshua', 'Led the people after Moses'),
      'pt': ('Josué', 'Guiou o povo depois de Moisés'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Rahab', 'Escondió a los espías'),
      'en': ('Rahab', 'Hid the spies'),
      'pt': ('Raabe', 'Escondeu os espias'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Débora', 'Profetisa que juzgaba a Israel'),
      'en': ('Deborah', 'Prophetess who judged Israel'),
      'pt': ('Débora', 'Profetisa que julgava Israel'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Gedeón', 'Venció con trescientos hombres'),
      'en': ('Gideon', 'Won with three hundred men'),
      'pt': ('Gideão', 'Venceu com trezentos homens'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Sansón', 'Su secreto estaba en su cabello'),
      'en': ('Samson', 'His secret was in his hair'),
      'pt': ('Sansão', 'Seu segredo estava no cabelo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Dalila', 'Hizo dormir al hombre más fuerte'),
      'en': ('Delilah', 'Put the strongest man to sleep'),
      'pt': ('Dalila', 'Fez dormir o homem mais forte'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Rut', 'Moabita que no abandonó a su suegra'),
      'en': ('Ruth', 'Moabite who never left her mother-in-law'),
      'pt': ('Rute', 'Moabita que não abandonou a sogra'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Noemí', 'Volvió de Moab con su nuera'),
      'en': ('Naomi', 'Returned from Moab with her daughter-in-law'),
      'pt': ('Noemi', 'Voltou de Moabe com a nora'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Booz', 'Se casó con Rut'),
      'en': ('Boaz', 'Married Ruth'),
      'pt': ('Boaz', 'Casou-se com Rute'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Ana', 'Oró por un hijo y nació Samuel'),
      'en': ('Hannah', 'Prayed for a son, and Samuel was born'),
      'pt': ('Ana', 'Orou por um filho e nasceu Samuel'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Samuel', 'De niño oyó que Dios lo llamaba de noche'),
      'en': ('Samuel', 'As a boy he heard God call at night'),
      'pt': ('Samuel', 'Quando menino ouviu Deus chamá-lo à noite'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Saúl', 'Primer rey de Israel'),
      'en': ('Saul', 'First king of Israel'),
      'pt': ('Saul', 'Primeiro rei de Israel'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Goliat', 'Gigante de Gat'),
      'en': ('Goliath', 'Giant from Gath'),
      'pt': ('Golias', 'Gigante de Gate'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('David', 'Venció al gigante con una piedra'),
      'en': ('David', 'Beat the giant with a stone'),
      'pt': ('Davi', 'Venceu o gigante com uma pedra'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jonatán', 'El mejor amigo de David'),
      'en': ('Jonathan', "David's best friend"),
      'pt': ('Jônatas', 'O melhor amigo de Davi'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Abigail', 'Llevó comida a David y evitó una matanza'),
      'en': ('Abigail', 'Took food to David and prevented bloodshed'),
      'pt': ('Abigail', 'Levou comida a Davi e evitou uma matança'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Mefiboset', 'Cojo que comía a la mesa del rey'),
      'en': ('Mephibosheth', "Lame man who ate at the king's table"),
      'pt': ('Mefibosete', 'Coxo que comia à mesa do rei'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Natán', 'Profeta que reprendió a David'),
      'en': ('Nathan', 'Prophet who rebuked David'),
      'pt': ('Natã', 'Profeta que repreendeu Davi'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Absalón', 'Quedó colgado de una encina'),
      'en': ('Absalom', 'Got caught in an oak tree'),
      'pt': ('Absalão', 'Ficou preso em um carvalho'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Salomón', 'Rey con corazón sabio'),
      'en': ('Solomon', 'King with a wise heart'),
      'pt': ('Salomão', 'Rei de coração sábio'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Acab', 'Rey malvado de Israel'),
      'en': ('Ahab', 'Wicked king of Israel'),
      'pt': ('Acabe', 'Rei mau de Israel'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jezabel', 'Reina que servía a Baal'),
      'en': ('Jezebel', 'Queen who served Baal'),
      'pt': ('Jezabel', 'Rainha que servia a Baal'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Elías', 'Subió al cielo en un torbellino'),
      'en': ('Elijah', 'Went up to heaven in a whirlwind'),
      'pt': ('Elias', 'Subiu ao céu em um redemoinho'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Eliseo', 'Recogió el manto de su maestro'),
      'en': ('Elisha', "Picked up his master's cloak"),
      'pt': ('Eliseu', 'Pegou o manto do seu mestre'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Naamán', 'Se sumergió siete veces en el Jordán'),
      'en': ('Naaman', 'Dipped seven times in the Jordan'),
      'pt': ('Naamã', 'Mergulhou sete vezes no Jordão'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Ezequías', 'Dios le dio quince años más'),
      'en': ('Hezekiah', 'God gave him fifteen more years'),
      'pt': ('Ezequias', 'Deus lhe deu mais quinze anos'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Josías', 'Fue rey a los ocho años'),
      'en': ('Josiah', 'Became king at eight years old'),
      'pt': ('Josias', 'Foi rei aos oito anos'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Esdras', 'Escriba experto en la ley de Moisés'),
      'en': ('Ezra', 'Scribe skilled in the law of Moses'),
      'pt': ('Esdras', 'Escriba versado na lei de Moisés'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Nehemías', 'Reconstruyó los muros de Jerusalén'),
      'en': ('Nehemiah', 'Rebuilt the walls of Jerusalem'),
      'pt': ('Neemias', 'Reconstruiu os muros de Jerusalém'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Mardoqueo', 'Crió a su prima Ester'),
      'en': ('Mordecai', 'Raised his cousin Esther'),
      'pt': ('Mardoqueu', 'Criou sua prima Ester'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Ester', 'Huérfana que llegó a ser reina'),
      'en': ('Esther', 'Orphan who became queen'),
      'pt': ('Ester', 'Órfã que se tornou rainha'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Isaías', 'Profeta que se ofreció para ser enviado'),
      'en': ('Isaiah', 'Prophet who offered to be sent'),
      'pt': ('Isaías', 'Profeta que se ofereceu para ser enviado'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Jeremías', 'Decía que era muy joven para hablar'),
      'en': ('Jeremiah', 'Said he was too young to speak'),
      'pt': ('Jeremias', 'Dizia que era muito jovem para falar'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Ezequiel', 'Vio un valle de huesos secos'),
      'en': ('Ezekiel', 'Saw a valley of dry bones'),
      'pt': ('Ezequiel', 'Viu um vale de ossos secos'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Nabucodonosor', 'Rey que hizo una estatua de oro'),
      'en': ('Nebuchadnezzar', 'King who made a golden statue'),
      'pt': ('Nabucodonosor', 'Rei que fez uma estátua de ouro'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Daniel', 'Lo echaron al foso de los leones'),
      'en': ('Daniel', "Thrown into the lions' den"),
      'pt': ('Daniel', 'Foi lançado na cova dos leões'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Joel', 'Anunció el derramamiento del Espíritu'),
      'en': ('Joel', 'Foretold the pouring out of the Spirit'),
      'pt': ('Joel', 'Anunciou o derramamento do Espírito'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Amós', 'Ganadero que Dios llamó a profetizar'),
      'en': ('Amos', 'Herdsman God called to prophesy'),
      'pt': ('Amós', 'Boiadeiro que Deus chamou a profetizar'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Jonás', 'Pasó tres días dentro de un pez'),
      'en': ('Jonah', 'Spent three days inside a fish'),
      'pt': ('Jonas', 'Passou três dias dentro de um peixe'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Herodes', 'Rey que se enojó con los magos'),
      'en': ('Herod', 'King furious with the wise men'),
      'pt': ('Herodes', 'Rei que se enfureceu com os magos'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Mateo', 'Cobraba impuestos y siguió a Jesús'),
      'en': ('Matthew', 'Left his tax booth to follow Jesus'),
      'pt': ('Mateus', 'Cobrava impostos e seguiu Jesus'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Bartolomé', 'Uno de los doce apóstoles'),
      'en': ('Bartholomew', 'One of the twelve apostles'),
      'pt': ('Bartolomeu', 'Um dos doze apóstolos'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Pedro', 'Caminó sobre el agua hacia Jesús'),
      'en': ('Peter', 'Walked on the water toward Jesus'),
      'pt': ('Pedro', 'Andou sobre as águas até Jesus'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Judas', 'Entregó a Jesús por treinta monedas'),
      'en': ('Judas', 'Betrayed Jesus for thirty coins'),
      'pt': ('Judas', 'Entregou Jesus por trinta moedas'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Caifás', 'Sumo sacerdote que interrogó a Jesús'),
      'en': ('Caiaphas', 'High priest who questioned Jesus'),
      'pt': ('Caifás', 'Sumo sacerdote que interrogou Jesus'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Barrabás', 'Preso que la gente pidió soltar'),
      'en': ('Barabbas', 'Prisoner the crowd asked to free'),
      'pt': ('Barrabás', 'Preso que o povo pediu para soltar'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Pilato', 'Se lavó las manos'),
      'en': ('Pilate', 'Washed his hands'),
      'pt': ('Pilatos', 'Lavou as mãos'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jairo', 'Rogó por su hija enferma'),
      'en': ('Jairus', 'Begged for his sick daughter'),
      'pt': ('Jairo', 'Rogou por sua filha doente'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Bartimeo', 'Ciego sentado junto al camino'),
      'en': ('Bartimaeus', 'Blind man sitting by the road'),
      'pt': ('Bartimeu', 'Cego sentado à beira do caminho'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Zacarías', 'Quedó mudo hasta nacer su hijo'),
      'en': ('Zechariah', 'Was mute until his son was born'),
      'pt': ('Zacarias', 'Ficou mudo até o filho nascer'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Gabriel', 'Ángel enviado a Nazaret'),
      'en': ('Gabriel', 'Angel sent to Nazareth'),
      'pt': ('Gabriel', 'Anjo enviado a Nazaré'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('María', 'Madre de Jesús'),
      'en': ('Mary', 'Mother of Jesus'),
      'pt': ('Maria', 'Mãe de Jesus'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Elisabet', 'Madre de Juan el Bautista'),
      'en': ('Elizabeth', 'Mother of John the Baptist'),
      'pt': ('Isabel', 'Mãe de João Batista'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Simeón', 'Tomó al niño Jesús en sus brazos'),
      'en': ('Simeon', 'Took baby Jesus in his arms'),
      'pt': ('Simeão', 'Tomou o menino Jesus nos braços'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Marta', 'Estaba ocupada con muchos quehaceres'),
      'en': ('Martha', 'Was busy with many chores'),
      'pt': ('Marta', 'Estava ocupada com muitos afazeres'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Zaqueo', 'Subió a un árbol para ver a Jesús'),
      'en': ('Zacchaeus', 'Climbed a tree to see Jesus'),
      'pt': ('Zaqueu', 'Subiu em uma árvore para ver Jesus'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Andrés', 'Hermano de Simón Pedro'),
      'en': ('Andrew', "Simon Peter's brother"),
      'pt': ('André', 'Irmão de Simão Pedro'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Nicodemo', 'Visitó a Jesús de noche'),
      'en': ('Nicodemus', 'Visited Jesus at night'),
      'pt': ('Nicodemos', 'Visitou Jesus à noite'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Lázaro', 'Salió vivo de su tumba'),
      'en': ('Lazarus', 'Came out of his tomb alive'),
      'pt': ('Lázaro', 'Saiu vivo do túmulo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Malco', 'Pedro le cortó la oreja'),
      'en': ('Malchus', 'Peter cut off his ear'),
      'pt': ('Malco', 'Pedro cortou a orelha dele'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Tomás', 'Quiso ver y tocar para creer'),
      'en': ('Thomas', 'Wanted to see and touch to believe'),
      'pt': ('Tomé', 'Quis ver e tocar para crer'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Bernabé', 'Su nombre significa: hijo de consolación'),
      'en': ('Barnabas', 'His name means: son of encouragement'),
      'pt': ('Barnabé', 'Seu nome significa: filho da consolação'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Esteban', 'Oraba mientras lo apedreaban'),
      'en': ('Stephen', 'Prayed while being stoned'),
      'pt': ('Estêvão', 'Orava enquanto o apedrejavam'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Felipe', 'Le explicó las Escrituras a un etíope'),
      'en': ('Philip', 'Explained Scripture to an Ethiopian'),
      'pt': ('Filipe', 'Explicou as Escrituras a um etíope'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Dorcas', 'Hacía ropa y ayudaba a los pobres'),
      'en': ('Dorcas', 'Made clothes and helped the poor'),
      'pt': ('Dorcas', 'Fazia roupas e ajudava os pobres'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Cornelio', 'Centurión de Cesarea que oraba siempre'),
      'en': ('Cornelius', 'Praying centurion from Caesarea'),
      'pt': ('Cornélio', 'Centurião de Cesareia que sempre orava'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Pablo', 'Antes se llamaba Saulo'),
      'en': ('Paul', 'Was also called Saul'),
      'pt': ('Paulo', 'Também se chamava Saulo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Lidia', 'Vendía telas de púrpura'),
      'en': ('Lydia', 'Sold purple cloth'),
      'pt': ('Lídia', 'Vendia tecidos de púrpura'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Silas', 'Cantó con Pablo en la cárcel'),
      'en': ('Silas', 'Sang with Paul in prison'),
      'pt': ('Silas', 'Cantou com Paulo na prisão'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Priscila', 'Hacía tiendas con Aquila'),
      'en': ('Priscilla', 'Made tents with Aquila'),
      'pt': ('Priscila', 'Fazia tendas com Áquila'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Eutico', 'Se durmió y cayó por la ventana'),
      'en': ('Eutychus', 'Fell asleep and out of the window'),
      'pt': ('Êutico', 'Dormiu e caiu da janela'),
    },
  ),
  (
    {ScrambleCategory.name, ScrambleCategory.book},
    {
      'es': ('Timoteo', 'Nieto de Loida e hijo de Eunice'),
      'en': ('Timothy', 'Grandson of Lois and son of Eunice'),
      'pt': ('Timóteo', 'Neto de Loide e filho de Eunice'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Zorobabel', 'Dirigió la obra del segundo templo'),
      'en': ('Zerubbabel', 'Led the work on the second temple'),
      'pt': ('Zorobabel', 'Dirigiu a obra do segundo templo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Abednego', 'Amigo de Daniel echado al horno'),
      'en': ('Abednego', "Daniel's friend thrown into the furnace"),
      'pt': ('Abednego', 'Amigo de Daniel lançado na fornalha'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Sadrac', 'Salió ileso del horno de fuego'),
      'en': ('Shadrach', 'Came out of the furnace unharmed'),
      'pt': ('Sadraque', 'Saiu ileso da fornalha de fogo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Onésimo', 'Esclavo por quien Pablo escribió una carta'),
      'en': ('Onesimus', 'Slave for whom Paul wrote a letter'),
      'pt': ('Onésimo', 'Escravo por quem Paulo escreveu uma carta'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Epafrodito', 'Llevó ayuda a Pablo desde Filipos'),
      'en': ('Epaphroditus', 'Brought Paul help from Philippi'),
      'pt': ('Epafrodito', 'Levou ajuda a Paulo desde Filipos'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Aristarco', 'Viajó con Pablo rumbo a Roma'),
      'en': ('Aristarchus', 'Traveled with Paul toward Rome'),
      'pt': ('Aristarco', 'Viajou com Paulo rumo a Roma'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Artajerjes', 'Rey que dejó ir a Nehemías'),
      'en': ('Artaxerxes', 'King who let Nehemiah go'),
      'pt': ('Artaxerxes', 'Rei que deixou Neemias partir'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Senaquerib', 'Rey asirio que amenazó a Ezequías'),
      'en': ('Sennacherib', 'Assyrian king who threatened Hezekiah'),
      'pt': ('Senaqueribe', 'Rei assírio que ameaçou Ezequias'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jeroboam', 'Rey que hizo dos becerros de oro'),
      'en': ('Jeroboam', 'King who made two golden calves'),
      'pt': ('Jeroboão', 'Rei que fez dois bezerros de ouro'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Josafat', 'Rey que venció con cantores al frente'),
      'en': ('Jehoshaphat', 'King who won with singers in front'),
      'pt': ('Josafá', 'Rei que venceu com cantores à frente'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Belsasar', 'Vio una mano escribir en la pared'),
      'en': ('Belshazzar', 'Saw a hand writing on the wall'),
      'pt': ('Belsazar', 'Viu uma mão escrever na parede'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Otoniel', 'Primer juez de Israel'),
      'en': ('Othniel', 'First judge of Israel'),
      'pt': ('Otniel', 'Primeiro juiz de Israel'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Potifar', 'Oficial egipcio que compró a José'),
      'en': ('Potiphar', 'Egyptian officer who bought Joseph'),
      'pt': ('Potifar', 'Oficial egípcio que comprou José'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jocabed', 'Madre de Moisés'),
      'en': ('Jochebed', 'Mother of Moses'),
      'pt': ('Joquebede', 'Mãe de Moisés'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Elimelec', 'Esposo de Noemí'),
      'en': ('Elimelech', "Naomi's husband"),
      'pt': ('Elimeleque', 'Marido de Noemi'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Eleazar', 'Hijo de Aarón que fue sumo sacerdote'),
      'en': ('Eleazar', "Aaron's son who became high priest"),
      'pt': ('Eleazar', 'Filho de Arão que foi sumo sacerdote'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Natanael', 'Jesús lo vio bajo la higuera'),
      'en': ('Nathanael', 'Jesus saw him under the fig tree'),
      'pt': ('Natanael', 'Jesus o viu debaixo da figueira'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Cleofas', 'Caminó con Jesús hacia Emaús'),
      'en': ('Cleopas', 'Walked with Jesus toward Emmaus'),
      'pt': ('Cleopas', 'Caminhou com Jesus rumo a Emaús'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Magdalena', 'María, la primera que vio a Jesús vivo'),
      'en': ('Magdalene', 'Mary, first to see Jesus alive again'),
      'pt': ('Madalena', 'Maria, a primeira a ver Jesus vivo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Ananías', 'Oró por Saulo y él volvió a ver'),
      'en': ('Ananias', 'Prayed for Saul and he could see again'),
      'pt': ('Ananias', 'Orou por Saulo e ele voltou a ver'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Safira', 'Mintió con su esposo sobre una venta'),
      'en': ('Sapphira', 'Lied with her husband about a sale'),
      'pt': ('Safira', 'Mentiu com o marido sobre uma venda'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Jetro', 'Suegro que aconsejó a Moisés'),
      'en': ('Jethro', 'Father-in-law who advised Moses'),
      'pt': ('Jetro', 'Sogro que aconselhou Moisés'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Nimrod', 'Gran cazador del Génesis'),
      'en': ('Nimrod', 'Mighty hunter in Genesis'),
      'pt': ('Ninrode', 'Grande caçador do Gênesis'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Labán', 'Padre de Raquel y Lea'),
      'en': ('Laban', 'Father of Rachel and Leah'),
      'pt': ('Labão', 'Pai de Raquel e Lia'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Lea', 'Primera esposa de Jacob'),
      'en': ('Leah', "Jacob's first wife"),
      'pt': ('Lia', 'Primeira esposa de Jacó'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Rubén', 'Hijo mayor de Jacob'),
      'en': ('Reuben', "Jacob's oldest son"),
      'pt': ('Rúben', 'Filho mais velho de Jacó'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Leví', 'De su tribu salían los sacerdotes'),
      'en': ('Levi', 'The priests came from his tribe'),
      'pt': ('Levi', 'Da sua tribo saíam os sacerdotes'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Iscariote', 'Sobrenombre del que traicionó a Jesús'),
      'en': ('Iscariot', 'Surname of the one who betrayed Jesus'),
      'pt': ('Iscariotes', 'Sobrenome de quem traiu Jesus'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Zebedeo', 'Pescador, padre de Jacobo y Juan'),
      'en': ('Zebedee', 'Fisherman, father of James and John'),
      'pt': ('Zebedeu', 'Pescador, pai de Tiago e João'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Agripa', 'Rey que escuchó la defensa de Pablo'),
      'en': ('Agrippa', "King who heard Paul's defense"),
      'pt': ('Agripa', 'Rei que ouviu a defesa de Paulo'),
    },
  ),
  (
    {ScrambleCategory.name},
    {
      'es': ('Quedorlaomer', 'Rey vencido por Abraham para librar a Lot'),
      'en': ('Chedorlaomer', 'King Abraham defeated to free Lot'),
      'pt': ('Quedorlaomer', 'Rei vencido por Abraão para livrar Ló'),
    },
  ),
  // ---- place ----
  (
    {ScrambleCategory.place},
    {
      'es': ('Edén', 'El huerto que Dios plantó'),
      'en': ('Eden', 'The garden God planted'),
      'pt': ('Éden', 'O jardim que Deus plantou'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Babel', 'Ciudad donde se confundieron las lenguas'),
      'en': ('Babel', 'City where languages were confused'),
      'pt': ('Babel', 'Cidade onde as línguas foram confundidas'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Canaán', 'La tierra prometida'),
      'en': ('Canaan', 'The promised land'),
      'pt': ('Canaã', 'A terra prometida'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Sodoma', 'Ciudad destruida con fuego y azufre'),
      'en': ('Sodom', 'City destroyed by fire and sulfur'),
      'pt': ('Sodoma', 'Cidade destruída com fogo e enxofre'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Egipto', 'Tierra donde Israel fue esclavo'),
      'en': ('Egypt', 'Land where Israel was enslaved'),
      'pt': ('Egito', 'Terra onde Israel foi escravo'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Sinaí', 'Monte donde bajó el Señor'),
      'en': ('Sinai', 'Mountain where the Lord came down'),
      'pt': ('Sinai', 'Monte onde o Senhor desceu'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Tabernáculo', 'Santuario hecho de cortinas'),
      'en': ('Tabernacle', 'Sanctuary made of curtains'),
      'pt': ('Tabernáculo', 'Santuário feito de cortinas'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Jericó', 'Sus muros cayeron'),
      'en': ('Jericho', 'Its walls fell down'),
      'pt': ('Jericó', 'Seus muros caíram'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Templo', 'Casa de Dios que hizo Salomón'),
      'en': ('Temple', 'House of God built by Solomon'),
      'pt': ('Templo', 'Casa de Deus que Salomão fez'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Babilonia', 'Junto a sus ríos lloraban los cautivos'),
      'en': ('Babylon', 'By its rivers the captives wept'),
      'pt': ('Babilônia', 'Junto aos seus rios choravam os cativos'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Nínive', 'Ciudad que creyó y ayunó'),
      'en': ('Nineveh', 'City that believed and fasted'),
      'pt': ('Nínive', 'Cidade que creu e jejuou'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Belén', 'Pueblo pequeño donde nació Jesús'),
      'en': ('Bethlehem', 'Small town where Jesus was born'),
      'pt': ('Belém', 'Cidade pequena onde Jesus nasceu'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Jordán', 'Río donde bautizaron a Jesús'),
      'en': ('Jordan', 'River where Jesus was baptized'),
      'pt': ('Jordão', 'Rio onde Jesus foi batizado'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Desierto', 'Allí fue tentado Jesús'),
      'en': ('Wilderness', 'Where Jesus was tempted'),
      'pt': ('Deserto', 'Ali Jesus foi tentado'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Galilea', 'Mar donde pescaban Pedro y Andrés'),
      'en': ('Galilee', 'Sea where Peter and Andrew fished'),
      'pt': ('Galileia', 'Mar onde Pedro e André pescavam'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Getsemaní', 'Jesús oró allí antes de su arresto'),
      'en': ('Gethsemane', 'Jesus prayed there before his arrest'),
      'pt': ('Getsêmani', 'Jesus orou ali antes de ser preso'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Gólgota', 'Lugar de la Calavera'),
      'en': ('Golgotha', 'Place of the Skull'),
      'pt': ('Gólgota', 'Lugar da Caveira'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Arimatea', 'Pueblo del José que enterró a Jesús'),
      'en': ('Arimathea', 'Town of the Joseph who buried Jesus'),
      'pt': ('Arimateia', 'Cidade do José que sepultou Jesus'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Capernaúm', 'Allí bajaron a un paralítico por el techo'),
      'en': ('Capernaum', 'Where a paralyzed man came through the roof'),
      'pt': ('Cafarnaum', 'Ali desceram um paralítico pelo telhado'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Nazaret', 'Pueblo donde se crió Jesús'),
      'en': ('Nazareth', 'Town where Jesus grew up'),
      'pt': ('Nazaré', 'Cidade onde Jesus cresceu'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Jerusalén', 'Ciudad por la que lloró Jesús'),
      'en': ('Jerusalem', 'City Jesus wept over'),
      'pt': ('Jerusalém', 'Cidade pela qual Jesus chorou'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Emaús', 'Dos discípulos iban hacia allá'),
      'en': ('Emmaus', 'Two disciples were walking there'),
      'pt': ('Emaús', 'Dois discípulos iam para lá'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Samaria', 'Región de la mujer del pozo'),
      'en': ('Samaria', 'Region of the woman at the well'),
      'pt': ('Samaria', 'Região da mulher do poço'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Betania', 'Aldea de Lázaro, María y Marta'),
      'en': ('Bethany', 'Village of Lazarus, Mary and Martha'),
      'pt': ('Betânia', 'Aldeia de Lázaro, Maria e Marta'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Mesopotamia', 'Allí vivía Abraham cuando Dios lo llamó'),
      'en': ('Mesopotamia', 'Abraham lived there when God called him'),
      'pt': ('Mesopotâmia', 'Ali vivia Abraão quando Deus o chamou'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Damasco', 'Saulo iba hacia esa ciudad'),
      'en': ('Damascus', 'Saul was on his way to that city'),
      'pt': ('Damasco', 'Saulo ia para essa cidade'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Éfeso', 'Ciudad de la diosa Diana'),
      'en': ('Ephesus', 'City of the goddess Artemis'),
      'pt': ('Éfeso', 'Cidade da deusa Diana'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Patmos', 'Isla donde Juan tuvo visiones'),
      'en': ('Patmos', 'Island where John saw visions'),
      'pt': ('Patmos', 'Ilha onde João teve visões'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Filadelfia', 'Iglesia con una puerta abierta'),
      'en': ('Philadelphia', 'Church with an open door'),
      'pt': ('Filadélfia', 'Igreja com uma porta aberta'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Laodicea', 'Iglesia tibia, ni fría ni caliente'),
      'en': ('Laodicea', 'Lukewarm church, neither hot nor cold'),
      'pt': ('Laodiceia', 'Igreja morna, nem fria nem quente'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Armagedón', 'Lugar de la batalla final'),
      'en': ('Armageddon', 'Place of the final battle'),
      'pt': ('Armagedom', 'Lugar da batalha final'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Macedonia', 'Un hombre de allí pidió ayuda a Pablo en visión'),
      'en': ('Macedonia', 'A man from there called Paul in a vision'),
      'pt': ('Macedônia', 'Um homem de lá chamou Paulo em visão'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Antioquía', 'Allí los llamaron cristianos por primera vez'),
      'en': ('Antioch', 'Where they were first called Christians'),
      'pt': ('Antioquia', 'Ali foram chamados cristãos pela primeira vez'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Decápolis', 'Región de diez ciudades'),
      'en': ('Decapolis', 'Region of ten cities'),
      'pt': ('Decápolis', 'Região de dez cidades'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Cesarea', 'Ciudad donde vivía Cornelio'),
      'en': ('Caesarea', 'City where Cornelius lived'),
      'pt': ('Cesareia', 'Cidade onde morava Cornélio'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Paraíso', 'Jesús lo prometió al ladrón en la cruz'),
      'en': ('Paradise', 'Jesus promised it to the thief on the cross'),
      'pt': ('Paraíso', 'Jesus o prometeu ao ladrão na cruz'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Asiria', 'Imperio cuya capital era Nínive'),
      'en': ('Assyria', 'Empire whose capital was Nineveh'),
      'pt': ('Assíria', 'Império cuja capital era Nínive'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Fenicia', 'Región de Tiro y Sidón'),
      'en': ('Phoenicia', 'Region of Tyre and Sidon'),
      'pt': ('Fenícia', 'Região de Tiro e Sidom'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Etiopía', 'De allí era el eunuco que oyó a Felipe'),
      'en': ('Ethiopia', 'Home of the official who heard Philip'),
      'pt': ('Etiópia', 'De lá era o eunuco que ouviu Filipe'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Pérgamo', 'Una de las siete iglesias, con P'),
      'en': ('Pergamum', 'One of the seven churches, with P'),
      'pt': ('Pérgamo', 'Uma das sete igrejas, com P'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Tiatira', 'Ciudad de donde venía Lidia'),
      'en': ('Thyatira', 'City Lydia came from'),
      'pt': ('Tiatira', 'Cidade de onde vinha Lídia'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Esmirna', 'Iglesia pobre que era rica en fe'),
      'en': ('Smyrna', 'Poor church that was rich in faith'),
      'pt': ('Esmirna', 'Igreja pobre que era rica em fé'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Creta', 'Isla donde Pablo dejó a Tito'),
      'en': ('Crete', 'Island where Paul left Titus'),
      'pt': ('Creta', 'Ilha onde Paulo deixou Tito'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Malta', 'Isla donde una víbora mordió a Pablo'),
      'en': ('Malta', 'Island where a viper bit Paul'),
      'pt': ('Malta', 'Ilha onde uma víbora mordeu Paulo'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Chipre', 'Isla de donde era Bernabé'),
      'en': ('Cyprus', 'Island Barnabas came from'),
      'pt': ('Chipre', 'Ilha de onde era Barnabé'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Atenas', 'Ciudad con un altar al dios no conocido'),
      'en': ('Athens', 'City with an altar to an unknown god'),
      'pt': ('Atenas', 'Cidade com um altar ao deus desconhecido'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Gomorra', 'Ciudad destruida junto con Sodoma'),
      'en': ('Gomorrah', 'City destroyed along with Sodom'),
      'pt': ('Gomorra', 'Cidade destruída junto com Sodoma'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Hebrón', 'Allí David empezó a reinar'),
      'en': ('Hebron', 'Where David began his reign'),
      'pt': ('Hebrom', 'Ali Davi começou a reinar'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Siquem', 'Allí enterraron los huesos de José'),
      'en': ('Shechem', "Where Joseph's bones were buried"),
      'pt': ('Siquém', 'Ali enterraram os ossos de José'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Betesda', 'Estanque donde Jesús sanó a un enfermo'),
      'en': ('Bethesda', 'Pool where Jesus healed a sick man'),
      'pt': ('Betesda', 'Tanque onde Jesus curou um enfermo'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Sinagoga', 'Los judíos se reúnen allí a leer la ley'),
      'en': ('Synagogue', 'Where Jews gather to read the law'),
      'pt': ('Sinagoga', 'Os judeus se reúnem ali para ler a lei'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Cielo', 'Jesús subió allí'),
      'en': ('Heaven', 'Jesus went up there'),
      'pt': ('Céu', 'Jesus subiu para lá'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Prisión', 'Un ángel sacó a Pedro de allí'),
      'en': ('Prison', 'An angel led Peter out of it'),
      'pt': ('Prisão', 'Um anjo tirou Pedro de lá'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Santuario', 'Lugar santo dedicado a Dios'),
      'en': ('Sanctuary', 'Holy place set apart for God'),
      'pt': ('Santuário', 'Lugar santo dedicado a Deus'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Areópago', 'Pablo habló allí a los griegos'),
      'en': ('Areopagus', 'Paul spoke there to the Greeks'),
      'pt': ('Areópago', 'Paulo falou ali aos gregos'),
    },
  ),
  (
    {ScrambleCategory.place},
    {
      'es': ('Fortaleza', 'Refugio con muros fuertes'),
      'en': ('Fortress', 'Refuge with strong walls'),
      'pt': ('Fortaleza', 'Refúgio com muros fortes'),
    },
  ),
  // ---- people ----
  (
    {ScrambleCategory.people},
    {
      'es': ('Faraón', 'No quiso dejar ir a Israel'),
      'en': ('Pharaoh', 'Refused to let Israel go'),
      'pt': ('Faraó', 'Não quis deixar Israel ir'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Filisteos', 'Pueblo enemigo de Israel'),
      'en': ('Philistines', 'Enemy people of Israel'),
      'pt': ('Filisteus', 'Povo inimigo de Israel'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Pastor', 'Cuida y guía a las ovejas'),
      'en': ('Shepherd', 'Cares for and guides the sheep'),
      'pt': ('Pastor', 'Cuida e guia as ovelhas'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Profeta', 'Habla de parte de Dios'),
      'en': ('Prophet', 'Speaks on behalf of God'),
      'pt': ('Profeta', 'Fala da parte de Deus'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Centurión', 'Militar romano con gran fe'),
      'en': ('Centurion', 'Roman officer with great faith'),
      'pt': ('Centurião', 'Militar romano de grande fé'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Ángel', 'Dio buenas noticias a los pastores'),
      'en': ('Angel', 'Gave good news to the shepherds'),
      'pt': ('Anjo', 'Deu boas notícias aos pastores'),
    },
  ),
  (
    {ScrambleCategory.people, ScrambleCategory.parable},
    {
      'es': ('Samaritano', 'Ayudó al herido del camino'),
      'en': ('Samaritan', 'Helped the wounded man on the road'),
      'pt': ('Samaritano', 'Ajudou o ferido no caminho'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Discípulo', 'Toma su cruz y sigue a Jesús'),
      'en': ('Disciple', 'Takes up the cross and follows Jesus'),
      'pt': ('Discípulo', 'Toma a sua cruz e segue Jesus'),
    },
  ),
  (
    {ScrambleCategory.people, ScrambleCategory.parable},
    {
      'es': ('Fariseo', 'Oraba dando gracias por no ser como otros'),
      'en': ('Pharisee', 'Thanked God he was not like others'),
      'pt': ('Fariseu', 'Orava grato por não ser como os outros'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Evangelista', 'Anuncia las buenas nuevas'),
      'en': ('Evangelist', 'Announces the good news'),
      'pt': ('Evangelista', 'Anuncia as boas novas'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Arcángel', 'Su voz sonará cuando vuelva el Señor'),
      'en': ('Archangel', 'His voice will sound when the Lord returns'),
      'pt': ('Arcanjo', 'Sua voz soará quando o Senhor voltar'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Sacerdote', 'Ofrecía sacrificios por el pueblo'),
      'en': ('Priest', 'Offered sacrifices for the people'),
      'pt': ('Sacerdote', 'Oferecia sacrifícios pelo povo'),
    },
  ),
  (
    {ScrambleCategory.people, ScrambleCategory.parable},
    {
      'es': ('Publicano', 'Cobraba impuestos para Roma'),
      'en': ('Publican', 'Collected taxes for Rome'),
      'pt': ('Publicano', 'Cobrava impostos para Roma'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Saduceo', 'No creía en la resurrección'),
      'en': ('Sadducee', 'Did not believe in the resurrection'),
      'pt': ('Saduceu', 'Não acreditava na ressurreição'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Levita', 'Ayudaba en el templo'),
      'en': ('Levite', 'Helped in the temple'),
      'pt': ('Levita', 'Ajudava no templo'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Carpintero', 'Oficio de José, el de Nazaret'),
      'en': ('Carpenter', 'Trade of Joseph of Nazareth'),
      'pt': ('Carpinteiro', 'Ofício de José de Nazaré'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Pescador', 'Oficio de Pedro y Andrés'),
      'en': ('Fisherman', 'Trade of Peter and Andrew'),
      'pt': ('Pescador', 'Ofício de Pedro e André'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Escriba', 'Copiaba y enseñaba la ley'),
      'en': ('Scribe', 'Copied and taught the law'),
      'pt': ('Escriba', 'Copiava e ensinava a lei'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Apóstol', 'Jesús escogió a doce'),
      'en': ('Apostle', 'Jesus chose twelve'),
      'pt': ('Apóstolo', 'Jesus escolheu doze'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Israelitas', 'Pueblo que cruzó el mar Rojo'),
      'en': ('Israelites', 'People who crossed the Red Sea'),
      'pt': ('Israelitas', 'Povo que atravessou o mar Vermelho'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Amalecitas', 'Josué los venció con Moisés orando'),
      'en': ('Amalekites', 'Joshua beat them while Moses prayed'),
      'pt': ('Amalequitas', 'Josué os venceu com Moisés orando'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Cananeos', 'Vivían en la tierra prometida'),
      'en': ('Canaanites', 'They lived in the promised land'),
      'pt': ('Cananeus', 'Viviam na terra prometida'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Gobernador', 'Cargo de José en Egipto'),
      'en': ('Governor', "Joseph's post in Egypt"),
      'pt': ('Governador', 'Cargo de José no Egito'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Reina', 'La de Sabá visitó a Salomón'),
      'en': ('Queen', 'The one from Sheba visited Solomon'),
      'pt': ('Rainha', 'A de Sabá visitou Salomão'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Soldado', 'Echó suertes por la ropa de Jesús'),
      'en': ('Soldier', "Cast lots for Jesus' clothes"),
      'pt': ('Soldado', 'Lançou sortes pela roupa de Jesus'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Viuda', 'Dio dos moneditas, todo lo que tenía'),
      'en': ('Widow', 'Gave two small coins, all she had'),
      'pt': ('Viúva', 'Deu duas moedinhas, tudo o que tinha'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Paralítico', 'Cuatro amigos lo bajaron por el techo'),
      'en': ('Paralytic', 'Four friends lowered him through a roof'),
      'pt': ('Paralítico', 'Quatro amigos o desceram pelo telhado'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Huérfano', 'Niño sin padres'),
      'en': ('Orphan', 'Child without parents'),
      'pt': ('Órfão', 'Criança sem pais'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Extranjero', 'Persona de otro país'),
      'en': ('Foreigner', 'Person from another country'),
      'pt': ('Estrangeiro', 'Pessoa de outro país'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Misionero', 'Viaja para hablar de Cristo'),
      'en': ('Missionary', 'Travels to tell about Christ'),
      'pt': ('Missionário', 'Viaja para falar de Cristo'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Embajador', 'Representa a su rey en otra tierra'),
      'en': ('Ambassador', 'Represents a king in another land'),
      'pt': ('Embaixador', 'Representa seu rei em outra terra'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Patriarca', 'Abraham, Isaac o Jacob'),
      'en': ('Patriarch', 'Abraham, Isaac or Jacob'),
      'pt': ('Patriarca', 'Abraão, Isaque ou Jacó'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Primogénito', 'Hijo mayor, con derecho a doble herencia'),
      'en': ('Firstborn', 'Oldest son, who got a double share'),
      'pt': ('Primogênito', 'Filho mais velho, com herança dobrada'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Descendencia', 'Abraham la tendría como las estrellas'),
      'en': ('Descendants', "Abraham's would be like the stars"),
      'pt': ('Descendência', 'A de Abraão seria como as estrelas'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Congregación', 'Grupo que se reúne para adorar'),
      'en': ('Congregation', 'Group that meets to worship'),
      'pt': ('Congregação', 'Grupo que se reúne para adorar'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Sanedrín', 'Consejo judío que juzgó a Jesús'),
      'en': ('Sanhedrin', 'Jewish council that tried Jesus'),
      'pt': ('Sinédrio', 'Conselho judaico que julgou Jesus'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Colaborador', 'Trabaja junto a otro en la misma obra'),
      'en': ('Coworker', 'Works beside you on the same task'),
      'pt': ('Colaborador', 'Trabalha junto com outro na mesma obra'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Carcelero', 'Creyó en Filipos tras un terremoto'),
      'en': ('Jailer', 'Believed in Philippi after an earthquake'),
      'pt': ('Carcereiro', 'Creu em Filipos depois de um terremoto'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Copero', 'Oficio de Nehemías ante el rey'),
      'en': ('Cupbearer', "Nehemiah's job before the king"),
      'pt': ('Copeiro', 'Ofício de Neemias diante do rei'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Sunamita', 'Hospedó a Eliseo en su casa'),
      'en': ('Shunammite', 'Gave Elisha a room in her home'),
      'pt': ('Sunamita', 'Hospedou Eliseu em sua casa'),
    },
  ),
  (
    {ScrambleCategory.people, ScrambleCategory.parable},
    {
      'es': ('Trabajadores', 'Todos cobraron igual en la viña'),
      'en': ('Laborers', 'All got equal pay in the vineyard'),
      'pt': ('Trabalhadores', 'Todos ganharam igual na vinha'),
    },
  ),
  (
    {ScrambleCategory.people, ScrambleCategory.parable},
    {
      'es': ('Comerciante', 'Vendió todo por una perla'),
      'en': ('Merchant', 'Sold everything for one pearl'),
      'pt': ('Comerciante', 'Vendeu tudo por uma pérola'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Agricultor', 'Siembra y espera la cosecha'),
      'en': ('Farmer', 'Plants and waits for the harvest'),
      'pt': ('Agricultor', 'Planta e espera a colheita'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Conquistador', 'Gana tierras en la guerra'),
      'en': ('Conqueror', 'Wins lands in war'),
      'pt': ('Conquistador', 'Ganha terras na guerra'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Emperador', 'Augusto lo era cuando nació Jesús'),
      'en': ('Emperor', 'Augustus was one when Jesus was born'),
      'pt': ('Imperador', 'Augusto era um quando Jesus nasceu'),
    },
  ),
  (
    {ScrambleCategory.people, ScrambleCategory.parable},
    {
      'es': ('Administrador', 'Cuida los bienes de su señor'),
      'en': ('Administrator', 'Manages what belongs to another'),
      'pt': ('Administrador', 'Cuida dos bens do seu senhor'),
    },
  ),
  (
    {ScrambleCategory.people},
    {
      'es': ('Abuela', 'Lo que era Loida de Timoteo'),
      'en': ('Grandmother', 'What Lois was to Timothy'),
      'pt': ('Avó', 'O que Loide era de Timóteo'),
    },
  ),
  // ---- book ----
  (
    {ScrambleCategory.book},
    {
      'es': ('Deuteronomio', 'Quinto libro de la Biblia'),
      'en': ('Deuteronomy', 'Fifth book of the Bible'),
      'pt': ('Deuteronômio', 'Quinto livro da Bíblia'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Salmo', 'Canto para alabar a Dios'),
      'en': ('Psalm', 'Song to praise God'),
      'pt': ('Salmo', 'Canto para louvar a Deus'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Eclesiastés', 'Libro que habla del tiempo para cada cosa'),
      'en': ('Ecclesiastes', 'Book about a time for each thing'),
      'pt': ('Eclesiastes', 'Livro que fala do tempo para cada coisa'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Lamentaciones', 'Libro que llora la caída de Jerusalén'),
      'en': ('Lamentations', 'Book that mourns the fall of Jerusalem'),
      'pt': ('Lamentações', 'Livro que chora a queda de Jerusalém'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Corintios', 'Pablo les escribió sobre el amor'),
      'en': ('Corinthians', 'Paul wrote to them about love'),
      'pt': ('Coríntios', 'Paulo escreveu a eles sobre o amor'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Filipenses', 'Carta alegre que Pablo escribió preso'),
      'en': ('Philippians', 'Joyful letter Paul wrote in prison'),
      'pt': ('Filipenses', 'Carta alegre que Paulo escreveu preso'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Tesalonicenses', 'Pablo les escribió dos cartas'),
      'en': ('Thessalonians', 'Paul wrote two letters to them'),
      'pt': ('Tessalonicenses', 'Paulo escreveu duas cartas a eles'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Apocalipsis', 'Último libro de la Biblia'),
      'en': ('Revelation', 'Last book of the Bible'),
      'pt': ('Apocalipse', 'Último livro da Bíblia'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Hechos', 'Cuenta cómo empezó la iglesia'),
      'en': ('Acts', 'Tells how the church began'),
      'pt': ('Atos', 'Conta como a igreja começou'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Romanos', 'Carta de Pablo a la capital del imperio'),
      'en': ('Romans', "Paul's letter to the empire's capital"),
      'pt': ('Romanos', 'Carta de Paulo à capital do império'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Génesis', 'Primero de la Biblia'),
      'en': ('Genesis', 'First one in the Bible'),
      'pt': ('Gênesis', 'Primeiro da Bíblia'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Éxodo', 'Cuenta la salida de Egipto'),
      'en': ('Exodus', 'Tells of leaving Egypt'),
      'pt': ('Êxodo', 'Conta a saída do Egito'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Levítico', 'Leyes para los sacerdotes'),
      'en': ('Leviticus', 'Laws for the priests'),
      'pt': ('Levítico', 'Leis para os sacerdotes'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Números', 'Cuenta los censos en el desierto'),
      'en': ('Numbers', 'Records the censuses in the desert'),
      'pt': ('Números', 'Conta os censos no deserto'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Proverbios', 'Dichos sabios de Salomón'),
      'en': ('Proverbs', 'Wise sayings of Solomon'),
      'pt': ('Provérbios', 'Ditos sábios de Salomão'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Gálatas', 'Carta que habla del fruto del Espíritu'),
      'en': ('Galatians', 'Letter about the fruit of the Spirit'),
      'pt': ('Gálatas', 'Carta que fala do fruto do Espírito'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Colosenses', 'Carta que presenta a Cristo sobre todas las cosas'),
      'en': ('Colossians', 'Letter that shows Christ above all things'),
      'pt': ('Colossenses', 'Carta que mostra Cristo acima de todas as coisas'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Hebreos', 'Carta con la lista de héroes de la fe'),
      'en': ('Hebrews', 'Letter with a list of heroes of faith'),
      'pt': ('Hebreus', 'Carta com a lista de heróis da fé'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Crónicas', 'Dos libros sobre los reyes de Judá'),
      'en': ('Chronicles', 'Two books about the kings of Judah'),
      'pt': ('Crônicas', 'Dois livros sobre os reis de Judá'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.people},
    {
      'es': ('Jueces', 'Habla de Gedeón, Débora y Sansón'),
      'en': ('Judges', 'Tells of Gideon, Deborah and Samson'),
      'pt': ('Juízes', 'Fala de Gideão, Débora e Sansão'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Oseas', 'Profeta que amó a una esposa infiel'),
      'en': ('Hosea', 'Prophet who loved an unfaithful wife'),
      'pt': ('Oseias', 'Profeta que amou uma esposa infiel'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Abdías', 'El más corto del Antiguo Testamento'),
      'en': ('Obadiah', 'Shortest one in the Old Testament'),
      'pt': ('Obadias', 'O mais curto do Antigo Testamento'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Miqueas', 'Anunció que el Mesías nacería en Belén'),
      'en': ('Micah', "Foretold the Messiah's birth in Bethlehem"),
      'pt': ('Miqueias', 'Anunciou que o Messias nasceria em Belém'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Habacuc', 'Profeta que preguntó a Dios hasta cuándo'),
      'en': ('Habakkuk', 'Prophet who asked God how long'),
      'pt': ('Habacuque', 'Profeta que perguntou a Deus até quando'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Sofonías', 'Profeta en tiempos del rey Josías'),
      'en': ('Zephaniah', 'Prophet in the days of King Josiah'),
      'pt': ('Sofonias', 'Profeta nos dias do rei Josias'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Hageo', 'Animó a terminar el templo'),
      'en': ('Haggai', 'Urged the people to finish the temple'),
      'pt': ('Ageu', 'Animou o povo a terminar o templo'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Malaquías', 'Último del Antiguo Testamento'),
      'en': ('Malachi', 'Last one in the Old Testament'),
      'pt': ('Malaquias', 'Último do Antigo Testamento'),
    },
  ),
  (
    {ScrambleCategory.book, ScrambleCategory.name},
    {
      'es': ('Filemón', 'Carta de Pablo al dueño de un esclavo'),
      'en': ('Philemon', "Paul's letter to a slave owner"),
      'pt': ('Filemom', 'Carta de Paulo ao dono de um escravo'),
    },
  ),
  (
    {ScrambleCategory.book},
    {
      'es': ('Pentateuco', 'Los primeros cinco libros'),
      'en': ('Pentateuch', 'The first five books'),
      'pt': ('Pentateuco', 'Os primeiros cinco livros'),
    },
  ),
  // ---- thing ----
  (
    {ScrambleCategory.thing},
    {
      'es': ('Altar', 'Noé hizo uno al salir del arca'),
      'en': ('Altar', 'Noah built one after leaving the ark'),
      'pt': ('Altar', 'Noé fez um ao sair da arca'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Candelabro', 'De oro puro, con seis brazos'),
      'en': ('Lampstand', 'Of pure gold, with six branches'),
      'pt': ('Candelabro', 'De ouro puro, com seis braços'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Honda', 'El arma de David'),
      'en': ('Sling', "David's weapon"),
      'pt': ('Funda', 'A arma de Davi'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Trono', 'Isaías vio al Señor sentado allí'),
      'en': ('Throne', 'Isaiah saw the Lord seated there'),
      'pt': ('Trono', 'Isaías viu o Senhor sentado ali'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Incienso', 'Regalo de los magos, con oro y mirra'),
      'en': ('Frankincense', 'Gift of the wise men, with gold and myrrh'),
      'pt': ('Incenso', 'Presente dos magos, com ouro e mirra'),
    },
  ),
  (
    {ScrambleCategory.thing, ScrambleCategory.parable},
    {
      'es': ('Red', 'Se rompía de tantos peces'),
      'en': ('Net', 'It was breaking with so many fish'),
      'pt': ('Rede', 'Quase se rompia de tantos peixes'),
    },
  ),
  (
    {ScrambleCategory.thing, ScrambleCategory.parable},
    {
      'es': ('Perla', 'Un mercader vendió todo por ella'),
      'en': ('Pearl', 'A merchant sold everything for it'),
      'pt': ('Pérola', 'Um negociante vendeu tudo por ela'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Pesebre', 'Primera cuna de Jesús'),
      'en': ('Manger', "Jesus' first bed"),
      'pt': ('Manjedoura', 'Primeiro berço de Jesus'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Cruz', 'Jesús la cargó hasta el Calvario'),
      'en': ('Cross', 'Jesus carried it to Calvary'),
      'pt': ('Cruz', 'Jesus a carregou até o Calvário'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Trompeta', 'La última anunciará la resurrección'),
      'en': ('Trumpet', 'The last one will raise the dead'),
      'pt': ('Trombeta', 'A última anunciará a ressurreição'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Instrumentos', 'Arpa, címbalos y flauta'),
      'en': ('Instruments', 'Harp, cymbals and flute'),
      'pt': ('Instrumentos', 'Harpa, címbalos e flauta'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Arca', 'La construyó Noé'),
      'en': ('Ark', 'Noah built it'),
      'pt': ('Arca', 'Noé a construiu'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Espada', 'Pedro usó una en el huerto'),
      'en': ('Sword', 'Peter used one in the garden'),
      'pt': ('Espada', 'Pedro usou uma no jardim'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Escudo', 'Protege al soldado de las flechas'),
      'en': ('Shield', 'Protects a soldier from arrows'),
      'pt': ('Escudo', 'Protege o soldado das flechas'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Corona', 'A Jesús le pusieron una de espinas'),
      'en': ('Crown', 'Jesus was given one made of thorns'),
      'pt': ('Coroa', 'Puseram em Jesus uma de espinhos'),
    },
  ),
  (
    {ScrambleCategory.thing, ScrambleCategory.parable},
    {
      'es': ('Anillo', 'El padre se lo puso al hijo pródigo'),
      'en': ('Ring', 'The father gave one to the lost son'),
      'pt': ('Anel', 'O pai o deu ao filho pródigo'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Túnica', 'Jacob le dio a José una de colores'),
      'en': ('Tunic', 'Jacob gave Joseph a colorful one'),
      'pt': ('Túnica', 'Jacó deu a José uma colorida'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Barca', 'Jesús dormía en ella en la tormenta'),
      'en': ('Boat', 'Jesus slept in it during the storm'),
      'pt': ('Barco', 'Jesus dormia nele na tempestade'),
    },
  ),
  (
    {ScrambleCategory.thing, ScrambleCategory.parable},
    {
      'es': ('Lámpara', 'Diez vírgenes llevaban una cada una'),
      'en': ('Lamp', 'Ten virgins each carried one'),
      'pt': ('Lâmpada', 'Dez virgens levavam uma cada'),
    },
  ),
  (
    {ScrambleCategory.thing, ScrambleCategory.parable},
    {
      'es': ('Moneda', 'Una mujer barrió la casa para hallarla'),
      'en': ('Coin', 'A woman swept her house to find it'),
      'pt': ('Moeda', 'Uma mulher varreu a casa para achá-la'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Arpa', 'David la tocaba para Saúl'),
      'en': ('Harp', 'David played it for Saul'),
      'pt': ('Harpa', 'Davi a tocava para Saul'),
    },
  ),
  (
    {ScrambleCategory.thing, ScrambleCategory.parable},
    {
      'es': ('Tesoro', 'Estaba escondido en un campo'),
      'en': ('Treasure', 'It was hidden in a field'),
      'pt': ('Tesouro', 'Estava escondido em um campo'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Pergamino', 'Piel para escribir que pidió Pablo'),
      'en': ('Parchment', 'Writing skin that Paul asked for'),
      'pt': ('Pergaminho', 'Pele para escrever que Paulo pediu'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Sandalias', 'Moisés se las quitó ante la zarza'),
      'en': ('Sandals', 'Moses took them off at the bush'),
      'pt': ('Sandálias', 'Moisés as tirou diante da sarça'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Escalera', 'Jacob la vio en su sueño'),
      'en': ('Ladder', 'Jacob saw it in his dream'),
      'pt': ('Escada', 'Jacó a viu em seu sonho'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Carro', 'Uno de fuego apareció ante Elías'),
      'en': ('Chariot', 'One of fire appeared to Elijah'),
      'pt': ('Carruagem', 'Uma de fogo apareceu a Elias'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Sepulcro', 'Lo cerraba una gran piedra'),
      'en': ('Tomb', 'A great stone closed it'),
      'pt': ('Sepulcro', 'Uma grande pedra o fechava'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Herramientas', 'Martillo, sierra y clavos'),
      'en': ('Tools', 'Hammer, saw and nails'),
      'pt': ('Ferramentas', 'Martelo, serra e pregos'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Estandarte', 'Bandera de cada tribu'),
      'en': ('Banner', 'Flag of each tribe'),
      'pt': ('Estandarte', 'Bandeira de cada tribo'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Pectoral', 'Llevaba doce piedras, una por tribu'),
      'en': ('Breastplate', 'It held twelve stones, one per tribe'),
      'pt': ('Peitoral', 'Levava doze pedras, uma por tribo'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Cisterna', 'Allí echaron a José sus hermanos'),
      'en': ('Cistern', "Joseph's brothers threw him into one"),
      'pt': ('Cisterna', 'Ali José foi lançado pelos irmãos'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Alabastro', 'Material del frasco de perfume'),
      'en': ('Alabaster', 'What the perfume jar was made of'),
      'pt': ('Alabastro', 'Material do frasco de perfume'),
    },
  ),
  (
    {ScrambleCategory.thing},
    {
      'es': ('Muralla', 'La de Jericó se cayó'),
      'en': ('Wall', "Jericho's fell down"),
      'pt': ('Muralha', 'A de Jericó caiu'),
    },
  ),
  // ---- food ----
  (
    {ScrambleCategory.food},
    {
      'es': ('Maná', 'Pan del cielo en el desierto'),
      'en': ('Manna', 'Bread from heaven in the desert'),
      'pt': ('Maná', 'Pão do céu no deserto'),
    },
  ),
  (
    {ScrambleCategory.food},
    {
      'es': ('Sal', 'Da sabor y conserva la comida'),
      'en': ('Salt', 'Gives flavor and preserves food'),
      'pt': ('Sal', 'Dá sabor e conserva a comida'),
    },
  ),
  (
    {ScrambleCategory.food},
    {
      'es': ('Pan', 'Jesús lo partió en la última cena'),
      'en': ('Bread', 'Jesus broke it at the last supper'),
      'pt': ('Pão', 'Jesus o partiu na última ceia'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.parable},
    {
      'es': ('Levadura', 'Hace crecer toda la masa'),
      'en': ('Yeast', 'Makes all the dough rise'),
      'pt': ('Fermento', 'Faz crescer toda a massa'),
    },
  ),
  (
    {ScrambleCategory.food},
    {
      'es': ('Miel', 'Juan el Bautista la comía'),
      'en': ('Honey', 'John the Baptist ate it'),
      'pt': ('Mel', 'João Batista o comia'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.nature},
    {
      'es': ('Higo', 'Fruta dulce de árbol de hojas grandes'),
      'en': ('Fig', 'Sweet fruit of a tree with big leaves'),
      'pt': ('Figo', 'Fruta doce de árvore de folhas grandes'),
    },
  ),
  (
    {ScrambleCategory.food},
    {
      'es': ('Aceite', 'A la viuda no se le acababa'),
      'en': ('Oil', "The widow's did not run out"),
      'pt': ('Azeite', 'O da viúva não acabava'),
    },
  ),
  (
    {ScrambleCategory.food},
    {
      'es': ('Vino', 'En Caná salió del agua'),
      'en': ('Wine', 'At Cana it came from water'),
      'pt': ('Vinho', 'Em Caná saiu da água'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.nature},
    {
      'es': ('Lentejas', 'Esaú cambió su derecho por un plato de ellas'),
      'en': ('Lentils', 'Esau traded his birthright for a bowl of them'),
      'pt': ('Lentilhas', 'Esaú trocou seu direito por um prato delas'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.nature},
    {
      'es': ('Uvas', 'Los espías trajeron un racimo enorme'),
      'en': ('Grapes', 'The spies brought back a huge bunch'),
      'pt': ('Uvas', 'Os espias trouxeram um cacho enorme'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.nature},
    {
      'es': ('Cebada', 'Rut la recogía en el campo'),
      'en': ('Barley', 'Ruth gathered it in the field'),
      'pt': ('Cevada', 'Rute a colhia no campo'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Codornices', 'Aves que Dios envió al desierto'),
      'en': ('Quail', 'Birds God sent into the desert'),
      'pt': ('Codornizes', 'Aves que Deus enviou ao deserto'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.nature, ScrambleCategory.parable},
    {
      'es': ('Trigo', 'Crecía junto a la cizaña'),
      'en': ('Wheat', 'It grew among the weeds'),
      'pt': ('Trigo', 'Crescia junto com o joio'),
    },
  ),
  (
    {ScrambleCategory.food},
    {
      'es': ('Leche', 'Abundaba en la tierra prometida'),
      'en': ('Milk', 'Plentiful in the promised land'),
      'pt': ('Leite', 'Havia muito na terra prometida'),
    },
  ),
  (
    {ScrambleCategory.food, ScrambleCategory.nature},
    {
      'es': ('Almendra', 'La dio la vara de Aarón'),
      'en': ('Almond', "Aaron's rod produced it"),
      'pt': ('Amêndoa', 'A vara de Arão a produziu'),
    },
  ),
  // ---- animal ----
  (
    {
      ScrambleCategory.animal,
      ScrambleCategory.nature,
      ScrambleCategory.parable,
    },
    {
      'es': ('Oveja', 'El pastor dejó noventa y nueve por hallarla'),
      'en': ('Sheep', 'The shepherd left ninety-nine to find it'),
      'pt': ('Ovelha', 'O pastor deixou noventa e nove para achá-la'),
    },
  ),
  (
    {
      ScrambleCategory.animal,
      ScrambleCategory.nature,
      ScrambleCategory.parable,
    },
    {
      'es': ('Cerdos', 'El hijo pródigo los cuidaba'),
      'en': ('Pigs', 'The lost son took care of them'),
      'pt': ('Porcos', 'O filho pródigo cuidava deles'),
    },
  ),
  (
    {
      ScrambleCategory.animal,
      ScrambleCategory.nature,
      ScrambleCategory.parable,
    },
    {
      'es': ('Perro', 'Lamía las llagas del pobre Lázaro'),
      'en': ('Dog', 'It licked the sores of poor Lazarus'),
      'pt': ('Cachorro', 'Lambia as feridas do pobre Lázaro'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Asna', 'Le habló a Balaam'),
      'en': ('Donkey', 'It spoke to Balaam'),
      'pt': ('Jumenta', 'Falou com Balaão'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Pollino', 'Jesús entró montado en él a Jerusalén'),
      'en': ('Colt', 'Jesus rode it into Jerusalem'),
      'pt': ('Jumentinho', 'Jesus entrou montado nele em Jerusalém'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Caballo', 'Tiraba de los carros del faraón'),
      'en': ('Horse', "It pulled Pharaoh's chariots"),
      'pt': ('Cavalo', 'Puxava os carros do faraó'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Oso', 'David lo venció cuando era pastor'),
      'en': ('Bear', 'David beat one when he was a shepherd'),
      'pt': ('Urso', 'Davi o venceu quando era pastor'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Lobo', 'El falso profeta es uno disfrazado'),
      'en': ('Wolf', 'A false prophet is one in disguise'),
      'pt': ('Lobo', 'O falso profeta é um disfarçado'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Zorro', 'Sansón juntó trescientos'),
      'en': ('Fox', 'Samson caught three hundred'),
      'pt': ('Raposa', 'Sansão juntou trezentas'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Hormiga', 'Ejemplo de trabajo para el perezoso'),
      'en': ('Ant', 'Example of hard work for the lazy'),
      'pt': ('Formiga', 'Exemplo de trabalho para o preguiçoso'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Abeja', 'Sansón halló su miel dentro de un león'),
      'en': ('Bee', 'Samson found its honey inside a lion'),
      'pt': ('Abelha', 'Sansão achou seu mel dentro de um leão'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Mosca', 'Una plaga de ellas llenó Egipto'),
      'en': ('Fly', 'A plague of them filled Egypt'),
      'pt': ('Mosca', 'Uma praga delas encheu o Egito'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Mosquito', 'Plaga que salió del polvo'),
      'en': ('Gnat', 'Plague that came from the dust'),
      'pt': ('Mosquito', 'Praga que saiu do pó'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Gorrión', 'Pajarito que Dios no olvida'),
      'en': ('Sparrow', 'Little bird that God does not forget'),
      'pt': ('Pardal', 'Passarinho que Deus não esquece'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Becerro', 'Israel hizo uno de oro'),
      'en': ('Calf', 'Israel made one of gold'),
      'pt': ('Bezerro', 'Israel fez um de ouro'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Carnero', 'Dios lo dio en lugar de Isaac'),
      'en': ('Ram', 'God gave it in place of Isaac'),
      'pt': ('Carneiro', 'Deus o deu no lugar de Isaque'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Cabrito', 'Jacob usó su piel para engañar a Isaac'),
      'en': ('Goat', 'Jacob used its skin to trick Isaac'),
      'pt': ('Cabrito', 'Jacó usou sua pele para enganar Isaque'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Escorpión', 'Tiene veneno en la cola'),
      'en': ('Scorpion', 'It has poison in its tail'),
      'pt': ('Escorpião', 'Tem veneno na cauda'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Víbora', 'Mordió a Pablo en Malta'),
      'en': ('Viper', 'It bit Paul on Malta'),
      'pt': ('Víbora', 'Mordeu Paulo em Malta'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Gusano', 'Secó la planta que daba sombra a Jonás'),
      'en': ('Worm', 'It withered the plant that shaded Jonah'),
      'pt': ('Verme', 'Secou a planta que dava sombra a Jonas'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Avestruz', 'Ave grande que no vuela'),
      'en': ('Ostrich', 'Large bird that cannot fly'),
      'pt': ('Avestruz', 'Ave grande que não voa'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Golondrina', 'Ave que viaja cuando llega el frío'),
      'en': ('Swallow', 'Bird that travels when the cold comes'),
      'pt': ('Andorinha', 'Ave que viaja quando chega o frio'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Gacela', 'Animal veloz de patas finas'),
      'en': ('Gazelle', 'Fast animal with thin legs'),
      'pt': ('Gazela', 'Animal veloz de patas finas'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Leopardo', 'Felino con manchas'),
      'en': ('Leopard', 'Big cat with spots'),
      'pt': ('Leopardo', 'Felino com manchas'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Behemot', 'Bestia enorme que se describe en Job'),
      'en': ('Behemoth', 'Huge beast described in Job'),
      'pt': ('Beemote', 'Fera enorme descrita em Jó'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Cocodrilo', 'Reptil grande del río Nilo'),
      'en': ('Crocodile', 'Large reptile of the Nile river'),
      'pt': ('Crocodilo', 'Réptil grande do rio Nilo'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Ganado', 'Abraham y Lot tenían mucho'),
      'en': ('Cattle', 'Abraham and Lot had many'),
      'pt': ('Gado', 'Abraão e Ló tinham muito'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Dromedario', 'Tiene una sola joroba'),
      'en': ('Dromedary', 'It has just one hump'),
      'pt': ('Dromedário', 'Tem uma só corcova'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Murciélago', 'Vuela de noche y duerme cabeza abajo'),
      'en': ('Bat', 'Flies at night and sleeps upside down'),
      'pt': ('Morcego', 'Voa à noite e dorme de cabeça para baixo'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Ciervo', 'Corre veloz por los montes'),
      'en': ('Deer', 'It runs fast over the hills'),
      'pt': ('Cervo', 'Corre veloz pelos montes'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Lechuza', 'Ave que ve en la oscuridad'),
      'en': ('Owl', 'Bird that sees in the dark'),
      'pt': ('Coruja', 'Ave que enxerga no escuro'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Rebaño', 'Los pastores lo cuidaban de noche en Belén'),
      'en': ('Flock', 'Shepherds watched it by night in Bethlehem'),
      'pt': ('Rebanho', 'Os pastores o guardavam à noite em Belém'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.nature},
    {
      'es': ('Hipopótamo', 'Animal enorme que vive en el río'),
      'en': ('Hippopotamus', 'Huge animal that lives in the river'),
      'pt': ('Hipopótamo', 'Animal enorme que vive no rio'),
    },
  ),
  (
    {ScrambleCategory.animal, ScrambleCategory.food, ScrambleCategory.nature},
    {
      'es': ('Pez', 'Uno muy grande se tragó a Jonás'),
      'en': ('Fish', 'A very big one swallowed Jonah'),
      'pt': ('Peixe', 'Um muito grande engoliu Jonas'),
    },
  ),
  // ---- nature ----
  (
    {ScrambleCategory.nature},
    {
      'es': ('Luz', 'Lo primero que Dios creó'),
      'en': ('Light', 'The first thing God created'),
      'pt': ('Luz', 'A primeira coisa que Deus criou'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.food},
    {
      'es': ('Vid', 'Planta que da uvas'),
      'en': ('Vine', 'Plant that gives grapes'),
      'pt': ('Videira', 'Planta que dá uvas'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.food, ScrambleCategory.parable},
    {
      'es': ('Mostaza', 'Semilla muy pequeña que crece mucho'),
      'en': ('Mustard', 'Tiny seed that grows large'),
      'pt': ('Mostarda', 'Semente pequenina que cresce muito'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Cordero', 'Animal que se comía en la Pascua'),
      'en': ('Lamb', 'Animal eaten at Passover'),
      'pt': ('Cordeiro', 'Animal que se comia na Páscoa'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Serpiente', 'Engañó a Eva'),
      'en': ('Serpent', 'It deceived Eve'),
      'pt': ('Serpente', 'Enganou Eva'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Paloma', 'Volvió a Noé con una hoja de olivo'),
      'en': ('Dove', 'Came back to Noah with an olive leaf'),
      'pt': ('Pomba', 'Voltou a Noé com uma folha de oliveira'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('León', 'Daniel pasó la noche con varios'),
      'en': ('Lion', 'Daniel spent the night with several'),
      'pt': ('Leão', 'Daniel passou a noite com vários'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Camello', 'Animal del desierto que cargaba bultos'),
      'en': ('Camel', 'Desert animal that carried loads'),
      'pt': ('Camelo', 'Animal do deserto que levava cargas'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Cuervo', 'Llevaba comida a Elías'),
      'en': ('Raven', 'It brought food to Elijah'),
      'pt': ('Corvo', 'Levava comida a Elias'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Langostas', 'Plaga que devoró lo verde de Egipto'),
      'en': ('Locusts', "Plague that ate Egypt's green plants"),
      'pt': ('Gafanhotos', 'Praga que devorou o verde do Egito'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Estrella', 'Guió a los sabios de oriente'),
      'en': ('Star', 'It guided the wise men'),
      'pt': ('Estrela', 'Guiou os magos do oriente'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Tormenta', 'Jesús la calmó en el lago'),
      'en': ('Thunderstorm', 'Jesus calmed bad weather on the lake'),
      'pt': ('Tempestade', 'Jesus a acalmou no lago'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Olivo', 'Crecía en el monte donde Jesús oraba'),
      'en': ('Olive', 'It grew on the mount where Jesus prayed'),
      'pt': ('Oliveira', 'Crescia no monte onde Jesus orava'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Sicómoro', 'Árbol al que subió Zaqueo'),
      'en': ('Sycamore', 'Tree Zacchaeus climbed'),
      'pt': ('Sicômoro', 'Árvore em que Zaqueu subiu'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Cedro', 'Árbol del Líbano usado en el templo'),
      'en': ('Cedar', 'Tree of Lebanon used in the temple'),
      'pt': ('Cedro', 'Árvore do Líbano usada no templo'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Relámpago', 'Luz que brilla en el cielo con truenos'),
      'en': ('Lightning', 'Flash in the sky before thunder'),
      'pt': ('Relâmpago', 'Clarão no céu com trovões'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Terremoto', 'Abrió las puertas de la cárcel de Pablo'),
      'en': ('Earthquake', "It opened Paul's prison doors"),
      'pt': ('Terremoto', 'Abriu as portas da prisão de Paulo'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Firmamento', 'Lo que Dios hizo el segundo día'),
      'en': ('Firmament', 'What God made on the second day'),
      'pt': ('Firmamento', 'O que Deus fez no segundo dia'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Leviatán', 'Gran criatura del mar en Job'),
      'en': ('Leviathan', 'Great sea creature in Job'),
      'pt': ('Leviatã', 'Grande criatura do mar em Jó'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Montaña', 'Más alta que un cerro'),
      'en': ('Mountain', 'Higher than a hill'),
      'pt': ('Montanha', 'Mais alta que um morro'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Águila', 'Ave que vuela muy alto'),
      'en': ('Eagle', 'Bird that soars very high'),
      'pt': ('Águia', 'Ave que voa muito alto'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Oscuridad', 'Cubrió Egipto tres días'),
      'en': ('Darkness', 'It covered Egypt for three days'),
      'pt': ('Escuridão', 'Cobriu o Egito por três dias'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Constelaciones', 'Grupos de estrellas, como Orión'),
      'en': ('Constellations', 'Groups of stars, like Orion'),
      'pt': ('Constelações', 'Grupos de estrelas, como Órion'),
    },
  ),
  (
    {ScrambleCategory.nature, ScrambleCategory.animal},
    {
      'es': ('Gallo', 'Cantó cuando Pedro negó a Jesús'),
      'en': ('Rooster', 'It crowed when Peter denied Jesus'),
      'pt': ('Galo', 'Cantou quando Pedro negou Jesus'),
    },
  ),
  (
    {ScrambleCategory.nature},
    {
      'es': ('Nube', 'Guió a Israel de día en el desierto'),
      'en': ('Cloud', 'It led Israel by day in the desert'),
      'pt': ('Nuvem', 'Guiou Israel de dia no deserto'),
    },
  ),
  // ---- feeling ----
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Justicia', 'Hacer lo que es recto ante Dios'),
      'en': ('Righteousness', 'Doing what is right before God'),
      'pt': ('Justiça', 'Fazer o que é reto diante de Deus'),
    },
  ),
  (
    {ScrambleCategory.feeling, ScrambleCategory.belief},
    {
      'es': ('Misericordia', 'Compasión por el que sufre o falla'),
      'en': ('Mercy', 'Compassion for those who suffer or fail'),
      'pt': ('Misericórdia', 'Compaixão por quem sofre ou falha'),
    },
  ),
  (
    {ScrambleCategory.feeling, ScrambleCategory.belief},
    {
      'es': ('Arrepentimiento', 'Cambio de corazón que da frutos'),
      'en': ('Repentance', 'Change of heart that bears fruit'),
      'pt': ('Arrependimento', 'Mudança de coração que dá frutos'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Mansedumbre', 'Fruto del Espíritu, junto a la templanza'),
      'en': ('Gentleness', 'Fruit of the Spirit, next to self-control'),
      'pt': ('Mansidão', 'Fruto do Espírito, junto ao domínio próprio'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Perseverancia', 'Seguir firme sin rendirse'),
      'en': ('Perseverance', 'Standing firm without giving up'),
      'pt': ('Perseverança', 'Seguir firme sem desistir'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Sabiduría', 'Salomón se la pidió a Dios'),
      'en': ('Wisdom', 'Solomon asked God for it'),
      'pt': ('Sabedoria', 'Salomão a pediu a Deus'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Agradecimiento', 'Lo mostró un solo leproso de los diez'),
      'en': ('Thankfulness', 'Only one of the ten lepers showed it'),
      'pt': ('Agradecimento', 'Só um dos dez leprosos mostrou'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Generosidad', 'Dar con gusto y sin medir'),
      'en': ('Generosity', 'Giving gladly without counting'),
      'pt': ('Generosidade', 'Dar com alegria e sem medir'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Benignidad', 'Trato amable y bueno con todos'),
      'en': ('Kindness', 'Being gentle and good to everyone'),
      'pt': ('Benignidade', 'Trato amável e bom com todos'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Hospitalidad', 'Abraham la mostró a tres visitantes'),
      'en': ('Hospitality', 'Abraham showed it to three visitors'),
      'pt': ('Hospitalidade', 'Abraão a mostrou a três visitantes'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Fidelidad', 'Cumplir siempre lo prometido'),
      'en': ('Faithfulness', 'Always keeping your promises'),
      'pt': ('Fidelidade', 'Cumprir sempre o prometido'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Humildad', 'No creerse más que los demás'),
      'en': ('Humility', 'Not thinking you are above others'),
      'pt': ('Humildade', 'Não se achar melhor que os outros'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Compasión', 'Sentir el dolor ajeno y ayudar'),
      'en': ('Compassion', "Feeling another's pain and helping"),
      'pt': ('Compaixão', 'Sentir a dor do outro e ajudar'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Esperanza', 'Confiar en que lo bueno vendrá'),
      'en': ('Hope', 'Trusting that good will come'),
      'pt': ('Esperança', 'Confiar que o bem virá'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Paciencia', 'Job es ejemplo de ella'),
      'en': ('Patience', 'Job is an example of it'),
      'pt': ('Paciência', 'Jó é exemplo dela'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Alegría', 'Lo que sintieron los pastores en Belén'),
      'en': ('Joy', 'What the shepherds felt in Bethlehem'),
      'pt': ('Alegria', 'O que os pastores sentiram em Belém'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Paz', 'Calma que Dios da al corazón'),
      'en': ('Peace', 'Calm that God gives the heart'),
      'pt': ('Paz', 'Calma que Deus dá ao coração'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Amor', 'El mandamiento más grande habla de él'),
      'en': ('Love', 'The greatest commandment is about it'),
      'pt': ('Amor', 'O maior mandamento fala dele'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Tristeza', 'La sintió María ante la tumba vacía'),
      'en': ('Sorrow', 'Mary felt it at the empty tomb'),
      'pt': ('Tristeza', 'Maria a sentiu diante do túmulo vazio'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Temor', 'Los discípulos lo sintieron en la tormenta'),
      'en': ('Fear', 'The disciples felt it in the storm'),
      'pt': ('Temor', 'Os discípulos o sentiram na tempestade'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Envidia', 'La sintieron los hermanos de José'),
      'en': ('Envy', "Joseph's brothers felt it"),
      'pt': ('Inveja', 'Os irmãos de José a sentiram'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Orgullo', 'Creerse superior a todos'),
      'en': ('Pride', 'Thinking you are above everyone'),
      'pt': ('Orgulho', 'Achar-se superior a todos'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Integridad', 'Hacer lo correcto aunque nadie mire'),
      'en': ('Integrity', 'Doing right even when no one sees'),
      'pt': ('Integridade', 'Fazer o certo mesmo sem ninguém ver'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Sinceridad', 'Hablar con verdad y sin fingir'),
      'en': ('Sincerity', 'Speaking truly without pretending'),
      'pt': ('Sinceridade', 'Falar com verdade e sem fingir'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Contentamiento', 'Estar satisfecho con lo que tienes'),
      'en': ('Contentment', 'Being satisfied with what you have'),
      'pt': ('Contentamento', 'Estar satisfeito com o que tem'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Remordimiento', 'Judas lo sintió después de traicionar'),
      'en': ('Remorse', 'Judas felt it after his betrayal'),
      'pt': ('Remorso', 'Judas o sentiu depois de trair'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Discernimiento', 'Saber distinguir lo bueno de lo malo'),
      'en': ('Discernment', 'Knowing how to tell good from evil'),
      'pt': ('Discernimento', 'Saber distinguir o bem do mal'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Entendimiento', 'Captar bien el sentido de algo'),
      'en': ('Understanding', 'Grasping what something really means'),
      'pt': ('Entendimento', 'Captar bem o sentido de algo'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Longanimidad', 'Mucha paciencia ante las ofensas'),
      'en': ('Forbearance', 'Great patience when offended'),
      'pt': ('Longanimidade', 'Muita paciência diante das ofensas'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Templanza', 'Dominio propio'),
      'en': ('Temperance', 'Self control'),
      'pt': ('Temperança', 'Domínio próprio'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Valor', 'David la tuvo frente a Goliat'),
      'en': ('Courage', 'David had it when facing Goliath'),
      'pt': ('Coragem', 'Davi a teve diante de Golias'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Confianza', 'Descansar en Dios sin dudar'),
      'en': ('Trust', 'Resting in God without doubting'),
      'pt': ('Confiança', 'Descansar em Deus sem duvidar'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Desesperación', 'Perder toda esperanza'),
      'en': ('Desperation', 'Losing all hope'),
      'pt': ('Desespero', 'Perder toda a esperança'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Incredulidad', 'Tomás la mostró hasta ver a Jesús'),
      'en': ('Unbelief', 'Thomas showed it until he saw Jesus'),
      'pt': ('Incredulidade', 'Tomé a mostrou até ver Jesus'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Fraternidad', 'Cariño como de hermanos'),
      'en': ('Brotherhood', 'Affection like that of a family'),
      'pt': ('Fraternidade', 'Carinho como de irmãos'),
    },
  ),
  (
    {ScrambleCategory.feeling},
    {
      'es': ('Preocupación', 'Marta la tenía por tantos quehaceres'),
      'en': ('Anxiety', 'Martha had it over so many chores'),
      'pt': ('Preocupação', 'Marta a tinha por tantos afazeres'),
    },
  ),
  // ---- verb ----
  (
    {ScrambleCategory.verb},
    {
      'es': ('Evangelizar', 'Llevar las buenas noticias a otros'),
      'en': ('Evangelize', 'Take the good news to others'),
      'pt': ('Evangelizar', 'Levar as boas notícias aos outros'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Bautizar', 'Juan lo hacía en el río'),
      'en': ('Baptize', 'John did it in the river'),
      'pt': ('Batizar', 'João fazia isso no rio'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Perdonar', 'No guardar rencor a quien te hizo daño'),
      'en': ('Forgive', 'Hold no grudge against someone who hurt you'),
      'pt': ('Perdoar', 'Não guardar rancor de quem fez mal'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Predicar', 'Anunciar el mensaje de Dios en público'),
      'en': ('Preach', "Announce God's message in public"),
      'pt': ('Pregar', 'Anunciar a mensagem de Deus em público'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Adorar', 'Dar honra solo a Dios'),
      'en': ('Worship', 'Give honor to God alone'),
      'pt': ('Adorar', 'Dar honra somente a Deus'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Ayunar', 'No comer por un tiempo para buscar a Dios'),
      'en': ('Fast', 'Go without food for a time to seek God'),
      'pt': ('Jejuar', 'Ficar sem comer para buscar a Deus'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Orar', 'Hablar con Dios'),
      'en': ('Pray', 'Talk with God'),
      'pt': ('Orar', 'Falar com Deus'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Creer', 'Tener fe en algo sin verlo'),
      'en': ('Believe', 'Have faith without seeing'),
      'pt': ('Crer', 'Ter fé sem ver'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Sanar', 'Jesús lo hizo con ciegos y cojos'),
      'en': ('Cure', 'Jesus did this for the blind and the lame'),
      'pt': ('Curar', 'Jesus fez isso com cegos e coxos'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Bendecir', 'Desear el bien de Dios a alguien'),
      'en': ('Bless', "Wish God's good upon someone"),
      'pt': ('Abençoar', 'Desejar o bem de Deus a alguém'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Multiplicar', 'Jesús lo hizo con panes y peces'),
      'en': ('Multiply', 'Jesus did this with loaves and fish'),
      'pt': ('Multiplicar', 'Jesus fez isso com pães e peixes'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Resucitar', 'Jesús lo hizo con Lázaro'),
      'en': ('Resurrect', 'Jesus did this for Lazarus'),
      'pt': ('Ressuscitar', 'Jesus fez isso com Lázaro'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Compartir', 'Dar a otros de lo que tienes'),
      'en': ('Share', 'Give others some of what you have'),
      'pt': ('Compartilhar', 'Dar aos outros do que você tem'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Glorificar', 'Dar toda la honra a Dios'),
      'en': ('Glorify', 'Give all the honor to God'),
      'pt': ('Glorificar', 'Dar toda a honra a Deus'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Testificar', 'Contar lo que Dios hizo en tu vida'),
      'en': ('Testify', 'Tell what God has done in your life'),
      'pt': ('Testemunhar', 'Contar o que Deus fez na sua vida'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Confesar', 'Reconocer una falta en voz alta'),
      'en': ('Confess', 'Admit a wrong out loud'),
      'pt': ('Confessar', 'Reconhecer uma falta em voz alta'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Alabar', 'Exaltar a Dios con cantos y palabras'),
      'en': ('Praise', 'Exalt God with songs and words'),
      'pt': ('Louvar', 'Exaltar a Deus com cantos e palavras'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Servir', 'Trabajar para el bien de otros'),
      'en': ('Serve', 'Work for the good of others'),
      'pt': ('Servir', 'Trabalhar para o bem dos outros'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Seguir', 'Lo que Jesús pidió a sus discípulos'),
      'en': ('Follow', 'What Jesus asked his disciples to do'),
      'pt': ('Seguir', 'O que Jesus pediu aos discípulos'),
    },
  ),
  (
    {ScrambleCategory.verb, ScrambleCategory.parable},
    {
      'es': ('Sembrar', 'Echar semillas en la tierra'),
      'en': ('Sow', 'Scatter seeds on the ground'),
      'pt': ('Semear', 'Jogar grãos na terra para plantar'),
    },
  ),
  (
    {ScrambleCategory.verb, ScrambleCategory.parable},
    {
      'es': ('Buscar', 'Lo que hizo el pastor con su oveja perdida'),
      'en': ('Seek', 'What the shepherd did for his lost sheep'),
      'pt': ('Buscar', 'O que o pastor fez pela ovelha perdida'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Cantar', 'Alabar con la voz y música'),
      'en': ('Sing', 'Make music with your voice'),
      'pt': ('Cantar', 'Louvar com a voz e música'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Transformar', 'Cambiar algo por completo'),
      'en': ('Transform', 'Change something completely'),
      'pt': ('Transformar', 'Mudar algo por completo'),
    },
  ),
  (
    {ScrambleCategory.verb, ScrambleCategory.parable},
    {
      'es': ('Edificar', 'Lo que hizo el hombre sabio sobre la roca'),
      'en': ('Build', 'What the wise man did on the rock'),
      'pt': ('Edificar', 'O que o homem sábio fez sobre a rocha'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Meditar', 'Pensar con calma en la palabra de Dios'),
      'en': ('Meditate', "Think calmly about God's word"),
      'pt': ('Meditar', 'Pensar com calma na palavra de Deus'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Desobedecer', 'Lo que hicieron Adán y Eva en el huerto'),
      'en': ('Disobey', 'What Adam and Eve did in the garden'),
      'pt': ('Desobedecer', 'O que Adão e Eva fizeram no jardim'),
    },
  ),
  (
    {ScrambleCategory.verb},
    {
      'es': ('Interpretar', 'José lo hacía con los sueños'),
      'en': ('Interpret', 'Joseph did this with dreams'),
      'pt': ('Interpretar', 'José fazia isso com os sonhos'),
    },
  ),
  // ---- event ----
  (
    {ScrambleCategory.event},
    {
      'es': ('Diluvio', 'Cuarenta días de agua sobre la tierra'),
      'en': ('Flood', 'Forty days of water on the earth'),
      'pt': ('Dilúvio', 'Quarenta dias de água sobre a terra'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Transfiguración', 'El rostro de Jesús brilló como el sol'),
      'en': ('Transfiguration', "Jesus' face shone like the sun"),
      'pt': ('Transfiguração', 'O rosto de Jesus brilhou como o sol'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Crucifixión', 'Así murió Jesús'),
      'en': ('Crucifixion', 'How Jesus died'),
      'pt': ('Crucificação', 'Assim morreu Jesus'),
    },
  ),
  (
    {ScrambleCategory.event, ScrambleCategory.belief},
    {
      'es': ('Resurrección', 'Volver a la vida después de morir'),
      'en': ('Resurrection', 'Coming back to life after death'),
      'pt': ('Ressurreição', 'Voltar à vida depois de morrer'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Pentecostés', 'Día en que vino el Espíritu Santo'),
      'en': ('Pentecost', 'Day the Holy Spirit came'),
      'pt': ('Pentecostes', 'Dia em que veio o Espírito Santo'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Tribulación', 'Tiempo de gran sufrimiento'),
      'en': ('Tribulation', 'Time of great suffering'),
      'pt': ('Tribulação', 'Tempo de grande sofrimento'),
    },
  ),
  (
    {ScrambleCategory.event, ScrambleCategory.belief},
    {
      'es': ('Creación', 'Dios la hizo en seis días'),
      'en': ('Creation', 'God did it in six days'),
      'pt': ('Criação', 'Deus a fez em seis dias'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Navidad', 'Celebra que Jesús nació'),
      'en': ('Christmas', 'Celebrates that Jesus was born'),
      'pt': ('Natal', 'Celebra que Jesus nasceu'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Pascua', 'Fiesta que recuerda la salida de Egipto'),
      'en': ('Passover', 'Feast that recalls leaving Egypt'),
      'pt': ('Páscoa', 'Festa que lembra a saída do Egito'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Nacimiento', 'El de Jesús fue en Belén'),
      'en': ('Birth', 'That of Jesus was in Bethlehem'),
      'pt': ('Nascimento', 'O de Jesus foi em Belém'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Ascensión', 'Jesús subió al cielo ante sus discípulos'),
      'en': ('Ascension', 'Jesus rose to heaven before his disciples'),
      'pt': ('Ascensão', 'Jesus subiu ao céu diante dos discípulos'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Peregrinación', 'Viaje a un lugar santo'),
      'en': ('Pilgrimage', 'Journey to a holy place'),
      'pt': ('Peregrinação', 'Viagem a um lugar santo'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Persecución', 'Saulo la hizo contra los cristianos'),
      'en': ('Persecution', 'Saul did this to the Christians'),
      'pt': ('Perseguição', 'Saulo a fez contra os cristãos'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Encarnación', 'El Hijo de Dios se hizo hombre'),
      'en': ('Incarnation', 'The Son of God became man'),
      'pt': ('Encarnação', 'O Filho de Deus se fez homem'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Anunciación', 'Gabriel le dijo a María que tendría un hijo'),
      'en': ('Annunciation', 'Gabriel told Mary she would have a son'),
      'pt': ('Anunciação', 'Gabriel disse a Maria que teria um filho'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Purificación', 'Limpieza según la ley de Moisés'),
      'en': ('Purification', 'Cleansing under the law of Moses'),
      'pt': ('Purificação', 'Limpeza segundo a lei de Moisés'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Cautiverio', 'Israel lo vivió en Babilonia'),
      'en': ('Captivity', 'Israel lived it in Babylon'),
      'pt': ('Cativeiro', 'Israel o viveu na Babilônia'),
    },
  ),
  (
    {ScrambleCategory.event, ScrambleCategory.belief},
    {
      'es': ('Conversión', 'La de Saulo fue camino a Damasco'),
      'en': ('Conversion', "Saul's came on the Damascus road"),
      'pt': ('Conversão', 'A de Saulo foi no caminho de Damasco'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Milagro', 'Algo que solo Dios puede hacer'),
      'en': ('Miracle', 'Something only God can do'),
      'pt': ('Milagre', 'Algo que só Deus pode fazer'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Boda', 'Jesús fue a una en Caná'),
      'en': ('Wedding', 'Jesus went to one in Cana'),
      'pt': ('Casamento', 'Jesus foi a um em Caná'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Naufragio', 'Pablo lo vivió cerca de Malta'),
      'en': ('Shipwreck', 'Paul lived through one near Malta'),
      'pt': ('Naufrágio', 'Paulo o viveu perto de Malta'),
    },
  ),
  (
    {ScrambleCategory.event, ScrambleCategory.parable},
    {
      'es': ('Celebración', 'El padre la hizo al volver su hijo'),
      'en': ('Celebration', 'The father held one for his returning son'),
      'pt': ('Celebração', 'O pai a fez quando o filho voltou'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Liberación', 'Dios la dio a Israel en Egipto'),
      'en': ('Deliverance', 'God gave it to Israel in Egypt'),
      'pt': ('Libertação', 'Deus a deu a Israel no Egito'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Destrucción', 'Jonás la anunció a Nínive'),
      'en': ('Destruction', 'Jonah announced it to Nineveh'),
      'pt': ('Destruição', 'Jonas a anunciou a Nínive'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Restauración', 'Job la vivió al final de su prueba'),
      'en': ('Restoration', 'Job lived it at the end of his trial'),
      'pt': ('Restauração', 'Jó a viveu no fim da sua prova'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Reconstrucción', 'Nehemías dirigió la del muro'),
      'en': ('Reconstruction', 'Nehemiah led that of the wall'),
      'pt': ('Reconstrução', 'Neemias dirigiu a do muro'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Tentación', 'Jesús la venció en el desierto'),
      'en': ('Temptation', 'Jesus overcame it in the desert'),
      'pt': ('Tentação', 'Jesus a venceu no deserto'),
    },
  ),
  (
    {ScrambleCategory.event},
    {
      'es': ('Avivamiento', 'La fe de un pueblo vuelve a encenderse'),
      'en': ('Awakening', "A people's faith is kindled again"),
      'pt': ('Avivamento', 'A fé de um povo volta a se acender'),
    },
  ),
  // ---- belief ----
  (
    {ScrambleCategory.belief},
    {
      'es': ('Mandamientos', 'Diez, escritos en tablas'),
      'en': ('Commandments', 'Ten, written on tablets'),
      'pt': ('Mandamentos', 'Dez, escritos em tábuas'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Consolador', 'Otro nombre del Espíritu Santo'),
      'en': ('Comforter', 'Another name for the Holy Spirit'),
      'pt': ('Consolador', 'Outro nome do Espírito Santo'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Justificación', 'Ser declarado justo ante Dios'),
      'en': ('Justification', 'Being declared right before God'),
      'pt': ('Justificação', 'Ser declarado justo diante de Deus'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Reconciliación', 'Volver a estar en paz con Dios'),
      'en': ('Reconciliation', 'Being at peace with God again'),
      'pt': ('Reconciliação', 'Voltar a estar em paz com Deus'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Gracia', 'Favor de Dios que nadie merece'),
      'en': ('Grace', "God's favor that no one deserves"),
      'pt': ('Graça', 'Favor de Deus que ninguém merece'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Santificación', 'La voluntad de Dios: ser apartados para él'),
      'en': ('Sanctification', "God's will: being set apart for him"),
      'pt': ('Santificação', 'A vontade de Deus: ser separados para ele'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Amén', 'Última palabra de la Biblia'),
      'en': ('Amen', 'Last word of the Bible'),
      'pt': ('Amém', 'Última palavra da Bíblia'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Redención', 'Rescate pagado por Cristo'),
      'en': ('Redemption', 'Rescue paid for by Christ'),
      'pt': ('Redenção', 'Resgate pago por Cristo'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Salvación', 'Regalo de Dios por medio de Jesús'),
      'en': ('Salvation', "God's gift through Jesus"),
      'pt': ('Salvação', 'Presente de Deus por meio de Jesus'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Providencia', 'Dios cuida y dirige todo'),
      'en': ('Providence', 'God cares for and guides everything'),
      'pt': ('Providência', 'Deus cuida e dirige tudo'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Omnipotente', 'Dios lo es: todo lo puede'),
      'en': ('Omnipotent', 'God is this: he can do all things'),
      'pt': ('Onipotente', 'Deus é assim: tudo pode'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Omnipresente', 'Dios lo es: está en todo lugar'),
      'en': ('Omnipresent', 'God is this: he is everywhere'),
      'pt': ('Onipresente', 'Deus é assim: está em todo lugar'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Intercesión', 'Orar en favor de otro'),
      'en': ('Intercession', 'Praying on behalf of another'),
      'pt': ('Intercessão', 'Orar em favor de outro'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Eternidad', 'Tiempo sin fin con Dios'),
      'en': ('Eternity', 'Time without end with God'),
      'pt': ('Eternidade', 'Tempo sem fim com Deus'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Regeneración', 'Nacer de nuevo'),
      'en': ('Regeneration', 'Being born again'),
      'pt': ('Regeneração', 'Nascer de novo'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Consagración', 'Apartar algo o a alguien para Dios'),
      'en': ('Consecration', 'Setting something apart for God'),
      'pt': ('Consagração', 'Separar algo ou alguém para Deus'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Testamento', 'La Biblia tiene dos: Antiguo y Nuevo'),
      'en': ('Testament', 'The Bible has two: Old and New'),
      'pt': ('Testamento', 'A Bíblia tem dois: Antigo e Novo'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Sacrificio', 'Ofrenda puesta en el altar'),
      'en': ('Sacrifice', 'Offering placed on the altar'),
      'pt': ('Sacrifício', 'Oferta posta no altar'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Promesa', 'Dios siempre cumple la suya'),
      'en': ('Promise', 'God always keeps his'),
      'pt': ('Promessa', 'Deus sempre cumpre a sua'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Pecado', 'Lo que nos separa de Dios'),
      'en': ('Sin', 'What separates us from God'),
      'pt': ('Pecado', 'O que nos separa de Deus'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Inspiración', 'Dios guió a quienes escribieron la Biblia'),
      'en': ('Inspiration', 'God guided those who wrote the Bible'),
      'pt': ('Inspiração', 'Deus guiou os que escreveram a Bíblia'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Comunión', 'Unión con Dios y con los hermanos'),
      'en': ('Communion', 'Unity with God and with believers'),
      'pt': ('Comunhão', 'União com Deus e com os irmãos'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Ministerio', 'Servicio en la iglesia'),
      'en': ('Ministry', 'Service in the church'),
      'pt': ('Ministério', 'Serviço na igreja'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Doctrina', 'Conjunto de enseñanzas de la iglesia'),
      'en': ('Doctrine', 'Body of teachings of the church'),
      'pt': ('Doutrina', 'Conjunto de ensinos da igreja'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Parábola', 'Historia con la que Jesús enseñaba'),
      'en': ('Parable', 'Story Jesus used for teaching'),
      'pt': ('Parábola', 'História com que Jesus ensinava'),
    },
  ),
  (
    {ScrambleCategory.belief},
    {
      'es': ('Verdad', 'Pilato preguntó qué era'),
      'en': ('Truth', 'Pilate asked what it was'),
      'pt': ('Verdade', 'Pilatos perguntou o que era'),
    },
  ),
  // ---- parable ----
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Sembrador', 'Su semilla cayó en cuatro terrenos'),
      'en': ('Sower', 'His seed fell on four kinds of ground'),
      'pt': ('Semeador', 'Sua semente caiu em quatro terrenos'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Pródigo', 'Hijo que gastó todo y volvió a casa'),
      'en': ('Prodigal', 'Son who spent it all and came home'),
      'pt': ('Pródigo', 'Filho que gastou tudo e voltou para casa'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Invitados', 'Dieron excusas para no ir a la gran cena'),
      'en': ('Guests', 'They made excuses to miss the great dinner'),
      'pt': ('Convidados', 'Deram desculpas para não ir à grande ceia'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Siervo', 'Le perdonaron mucho y él no perdonó'),
      'en': ('Servant', 'He was forgiven much but did not forgive'),
      'pt': ('Servo', 'Foi muito perdoado e não perdoou'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Vírgenes', 'Cinco prudentes y cinco insensatas'),
      'en': ('Virgins', 'Five were wise and five were foolish'),
      'pt': ('Virgens', 'Cinco prudentes e cinco insensatas'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Labradores', 'No quisieron entregar los frutos de la viña'),
      'en': ('Tenants', "They refused to hand over the vineyard's fruit"),
      'pt': ('Lavradores', 'Não quiseram entregar os frutos da vinha'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Mesonero', 'Cuidó al herido que le dejó el samaritano'),
      'en': ('Innkeeper', 'Cared for the wounded man the Samaritan left'),
      'pt': ('Hospedeiro', 'Cuidou do ferido que o samaritano deixou'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Ladrones', 'Asaltaron al viajero camino a Jericó'),
      'en': ('Robbers', 'They attacked the traveler going to Jericho'),
      'pt': ('Ladrões', 'Assaltaram o viajante no caminho de Jericó'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.people},
    {
      'es': ('Constructores', 'Uno usó roca y el otro arena'),
      'en': ('Builders', 'One used rock and the other sand'),
      'pt': ('Construtores', 'Um usou rocha e o outro areia'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.thing},
    {
      'es': ('Herencia', 'El hijo menor la pidió antes de tiempo'),
      'en': ('Inheritance', 'The younger son asked for it early'),
      'pt': ('Herança', 'O filho mais novo a pediu antes do tempo'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.thing},
    {
      'es': ('Talentos', 'Un siervo escondió el suyo en la tierra'),
      'en': ('Talents', 'One servant hid his in the ground'),
      'pt': ('Talentos', 'Um servo escondeu o seu na terra'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.thing},
    {
      'es': ('Deuda', 'El rey se la perdonó a su siervo'),
      'en': ('Debt', "The king forgave his servant's"),
      'pt': ('Dívida', 'O rei a perdoou ao seu servo'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.nature},
    {
      'es': ('Semilla', 'Una parte cayó entre espinos'),
      'en': ('Seed', 'Some of it fell among thorns'),
      'pt': ('Semente', 'Uma parte caiu entre espinhos'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.nature},
    {
      'es': ('Cizaña', 'El enemigo la sembró entre el trigo'),
      'en': ('Weeds', 'The enemy planted them among the wheat'),
      'pt': ('Joio', 'O inimigo o semeou entre o trigo'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.nature},
    {
      'es': ('Cosecha', 'El rico no tenía dónde guardarla'),
      'en': ('Harvest', 'The rich man had nowhere to store it'),
      'pt': ('Colheita', 'O rico não tinha onde guardá-la'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.place},
    {
      'es': ('Granero', 'El rico insensato quería uno más grande'),
      'en': ('Barn', 'The rich fool wanted a bigger one'),
      'pt': ('Celeiro', 'O rico insensato queria um maior'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.place},
    {
      'es': ('Viña', 'Allí contrataron obreros a distintas horas'),
      'en': ('Vineyard', 'Workers were hired there at different hours'),
      'pt': ('Vinha', 'Ali contrataram operários em várias horas'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.event},
    {
      'es': ('Banquete', 'Gran cena a la que llamaron a los pobres'),
      'en': ('Banquet', 'Great dinner to which the poor were called'),
      'pt': ('Banquete', 'Grande ceia para a qual chamaram os pobres'),
    },
  ),
  (
    {ScrambleCategory.parable, ScrambleCategory.feeling},
    {
      'es': ('Prudencia', 'La tuvo quien llevó aceite de sobra'),
      'en': ('Prudence', 'Shown by those who brought extra oil'),
      'pt': ('Prudência', 'Teve-a quem levou azeite a mais'),
    },
  ),
];
