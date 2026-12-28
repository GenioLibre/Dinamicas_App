/// Palabras de Descífralo: por idioma, la palabra y su pista.
/// La pista también es la frase que se lee al final.
/// El nivel sale de la cantidad de letras, así que cambia con el idioma.
const List<Map<String, (String word, String hint)>> scrambleEntries = [
  {
    'es': ('Eva', 'Madre de todos los vivientes'),
    'en': ('Eve', 'Mother of all the living'),
    'pt': ('Eva', 'Mãe de todos os viventes'),
  },
  {
    'es': ('Adán', 'Formado del polvo de la tierra'),
    'en': ('Adam', 'Formed from the dust of the ground'),
    'pt': ('Adão', 'Formado do pó da terra'),
  },
  {
    'es': ('Caín', 'Mató a su hermano en el campo'),
    'en': ('Cain', 'Killed his brother in the field'),
    'pt': ('Caim', 'Matou o irmão no campo'),
  },
  {
    'es': ('Abel', 'Dios miró con agrado su ofrenda'),
    'en': ('Abel', 'God looked with favor on his offering'),
    'pt': ('Abel', 'Deus se agradou da sua oferta'),
  },
  {
    'es': ('Enoc', 'Caminó con Dios, y Dios se lo llevó'),
    'en': ('Enoch', 'Walked with God, and God took him'),
    'pt': ('Enoque', 'Andou com Deus, e Deus o levou'),
  },
  {
    'es': ('Matusalén', 'Vivió 969 años'),
    'en': ('Methuselah', 'Lived 969 years'),
    'pt': ('Matusalém', 'Viveu 969 anos'),
  },
  {
    'es': ('Noé', 'Construyó un arca de madera'),
    'en': ('Noah', 'Built an ark of wood'),
    'pt': ('Noé', 'Construiu uma arca de madeira'),
  },
  {
    'es': ('Diluvio', 'Cuarenta días de agua sobre la tierra'),
    'en': ('Flood', 'Forty days of water on the earth'),
    'pt': ('Dilúvio', 'Quarenta dias de água sobre a terra'),
  },
  {
    'es': ('Altar', 'Noé hizo uno al salir del arca'),
    'en': ('Altar', 'Noah built one after leaving the ark'),
    'pt': ('Altar', 'Noé fez um ao sair da arca'),
  },
  {
    'es': ('Edén', 'El huerto que Dios plantó'),
    'en': ('Eden', 'The garden God planted'),
    'pt': ('Éden', 'O jardim que Deus plantou'),
  },
  {
    'es': ('Babel', 'Ciudad donde se confundieron las lenguas'),
    'en': ('Babel', 'City where languages were confused'),
    'pt': ('Babel', 'Cidade onde as línguas foram confundidas'),
  },
  {
    'es': ('Melquisedec', 'Rey de Salem y sacerdote'),
    'en': ('Melchizedek', 'King of Salem and priest'),
    'pt': ('Melquisedeque', 'Rei de Salém e sacerdote'),
  },
  {
    'es': ('Abraham', 'Padre de muchas naciones'),
    'en': ('Abraham', 'Father of many nations'),
    'pt': ('Abraão', 'Pai de muitas nações'),
  },
  {
    'es': ('Sara', 'Tuvo un hijo en su vejez'),
    'en': ('Sarah', 'Had a son in her old age'),
    'pt': ('Sara', 'Teve um filho na velhice'),
  },
  {
    'es': ('Agar', 'Madre de Ismael'),
    'en': ('Hagar', 'Mother of Ishmael'),
    'pt': ('Agar', 'Mãe de Ismael'),
  },
  {
    'es': ('Ismael', 'Su nombre significa: Dios oye'),
    'en': ('Ishmael', 'His name means: God hears'),
    'pt': ('Ismael', 'Seu nome significa: Deus ouve'),
  },
  {
    'es': ('Canaán', 'La tierra prometida'),
    'en': ('Canaan', 'The promised land'),
    'pt': ('Canaã', 'A terra prometida'),
  },
  {
    'es': ('Sodoma', 'Ciudad destruida con fuego y azufre'),
    'en': ('Sodom', 'City destroyed by fire and sulfur'),
    'pt': ('Sodoma', 'Cidade destruída com fogo e enxofre'),
  },
  {
    'es': ('Isaac', 'Su padre lo puso sobre el altar'),
    'en': ('Isaac', 'His father laid him on the altar'),
    'pt': ('Isaque', 'Seu pai o colocou sobre o altar'),
  },
  {
    'es': ('Rebeca', 'Dio agua a los camellos'),
    'en': ('Rebekah', 'Drew water for the camels'),
    'pt': ('Rebeca', 'Deu água aos camelos'),
  },
  {
    'es': ('Esaú', 'Vendió su primogenitura por comida'),
    'en': ('Esau', 'Sold his birthright for a meal'),
    'pt': ('Esaú', 'Vendeu sua primogenitura por comida'),
  },
  {
    'es': ('Jacob', 'Soñó con una escalera al cielo'),
    'en': ('Jacob', 'Dreamed of a ladder to heaven'),
    'pt': ('Jacó', 'Sonhou com uma escada até o céu'),
  },
  {
    'es': ('Raquel', 'Jacob trabajó siete años por ella'),
    'en': ('Rachel', 'Jacob worked seven years for her'),
    'pt': ('Raquel', 'Jacó trabalhou sete anos por ela'),
  },
  {
    'es': ('José', 'Su padre le hizo una túnica especial'),
    'en': ('Joseph', 'His father made him a special robe'),
    'pt': ('José', 'Seu pai lhe fez uma túnica especial'),
  },
  {
    'es': ('Benjamín', 'El hijo menor de Jacob'),
    'en': ('Benjamin', "Jacob's youngest son"),
    'pt': ('Benjamim', 'O filho mais novo de Jacó'),
  },
  {
    'es': ('Moisés', 'Dios lo llamó desde una zarza'),
    'en': ('Moses', 'God called him from a bush'),
    'pt': ('Moisés', 'Deus o chamou de uma sarça'),
  },
  {
    'es': ('Aarón', 'Habló por su hermano ante el pueblo'),
    'en': ('Aaron', 'Spoke for his brother to the people'),
    'pt': ('Arão', 'Falou pelo irmão diante do povo'),
  },
  {
    'es': ('Miriam', 'Danzó con un pandero tras cruzar el mar'),
    'en': ('Miriam', 'Danced with a tambourine after the sea'),
    'pt': ('Miriã', 'Dançou com um tamborim após o mar'),
  },
  {
    'es': ('Faraón', 'No quiso dejar ir a Israel'),
    'en': ('Pharaoh', 'Refused to let Israel go'),
    'pt': ('Faraó', 'Não quis deixar Israel ir'),
  },
  {
    'es': ('Egipto', 'Tierra donde Israel fue esclavo'),
    'en': ('Egypt', 'Land where Israel was enslaved'),
    'pt': ('Egito', 'Terra onde Israel foi escravo'),
  },
  {
    'es': ('Maná', 'Pan del cielo en el desierto'),
    'en': ('Manna', 'Bread from heaven in the desert'),
    'pt': ('Maná', 'Pão do céu no deserto'),
  },
  {
    'es': ('Sinaí', 'Monte donde bajó el Señor'),
    'en': ('Sinai', 'Mountain where the Lord came down'),
    'pt': ('Sinai', 'Monte onde o Senhor desceu'),
  },
  {
    'es': ('Mandamientos', 'Diez, escritos en tablas'),
    'en': ('Commandments', 'Ten, written on tablets'),
    'pt': ('Mandamentos', 'Dez, escritos em tábuas'),
  },
  {
    'es': ('Tabernáculo', 'Santuario hecho de cortinas'),
    'en': ('Tabernacle', 'Sanctuary made of curtains'),
    'pt': ('Tabernáculo', 'Santuário feito de cortinas'),
  },
  {
    'es': ('Candelabro', 'De oro puro, con seis brazos'),
    'en': ('Lampstand', 'Of pure gold, with six branches'),
    'pt': ('Candelabro', 'De ouro puro, com seis braços'),
  },
  {
    'es': ('Caleb', 'Espía que siguió fielmente a Dios'),
    'en': ('Caleb', 'Spy who followed God faithfully'),
    'pt': ('Calebe', 'Espia que seguiu a Deus fielmente'),
  },
  {
    'es': ('Deuteronomio', 'Quinto libro de la Biblia'),
    'en': ('Deuteronomy', 'Fifth book of the Bible'),
    'pt': ('Deuteronômio', 'Quinto livro da Bíblia'),
  },
  {
    'es': ('Josué', 'Guió al pueblo después de Moisés'),
    'en': ('Joshua', 'Led the people after Moses'),
    'pt': ('Josué', 'Guiou o povo depois de Moisés'),
  },
  {
    'es': ('Rahab', 'Escondió a los espías'),
    'en': ('Rahab', 'Hid the spies'),
    'pt': ('Raabe', 'Escondeu os espias'),
  },
  {
    'es': ('Jericó', 'Sus muros cayeron'),
    'en': ('Jericho', 'Its walls fell down'),
    'pt': ('Jericó', 'Seus muros caíram'),
  },
  {
    'es': ('Débora', 'Profetisa que juzgaba a Israel'),
    'en': ('Deborah', 'Prophetess who judged Israel'),
    'pt': ('Débora', 'Profetisa que julgava Israel'),
  },
  {
    'es': ('Gedeón', 'Venció con trescientos hombres'),
    'en': ('Gideon', 'Won with three hundred men'),
    'pt': ('Gideão', 'Venceu com trezentos homens'),
  },
  {
    'es': ('Sansón', 'Su secreto estaba en su cabello'),
    'en': ('Samson', 'His secret was in his hair'),
    'pt': ('Sansão', 'Seu segredo estava no cabelo'),
  },
  {
    'es': ('Dalila', 'Hizo dormir al hombre más fuerte'),
    'en': ('Delilah', 'Put the strongest man to sleep'),
    'pt': ('Dalila', 'Fez dormir o homem mais forte'),
  },
  {
    'es': ('Rut', 'Moabita que no abandonó a su suegra'),
    'en': ('Ruth', 'Moabite who never left her mother-in-law'),
    'pt': ('Rute', 'Moabita que não abandonou a sogra'),
  },
  {
    'es': ('Noemí', 'Volvió de Moab con su nuera'),
    'en': ('Naomi', 'Returned from Moab with her daughter-in-law'),
    'pt': ('Noemi', 'Voltou de Moabe com a nora'),
  },
  {
    'es': ('Booz', 'Se casó con Rut'),
    'en': ('Boaz', 'Married Ruth'),
    'pt': ('Boaz', 'Casou-se com Rute'),
  },
  {
    'es': ('Ana', 'Oró por un hijo y nació Samuel'),
    'en': ('Hannah', 'Prayed for a son, and Samuel was born'),
    'pt': ('Ana', 'Orou por um filho e nasceu Samuel'),
  },
  {
    'es': ('Samuel', 'De niño oyó que Dios lo llamaba de noche'),
    'en': ('Samuel', 'As a boy he heard God call at night'),
    'pt': ('Samuel', 'Quando menino ouviu Deus chamá-lo à noite'),
  },
  {
    'es': ('Saúl', 'Primer rey de Israel'),
    'en': ('Saul', 'First king of Israel'),
    'pt': ('Saul', 'Primeiro rei de Israel'),
  },
  {
    'es': ('Filisteos', 'Pueblo enemigo de Israel'),
    'en': ('Philistines', 'Enemy people of Israel'),
    'pt': ('Filisteus', 'Povo inimigo de Israel'),
  },
  {
    'es': ('Goliat', 'Gigante de Gat'),
    'en': ('Goliath', 'Giant from Gath'),
    'pt': ('Golias', 'Gigante de Gate'),
  },
  {
    'es': ('Honda', 'El arma de David'),
    'en': ('Sling', "David's weapon"),
    'pt': ('Funda', 'A arma de Davi'),
  },
  {
    'es': ('David', 'Venció al gigante con una piedra'),
    'en': ('David', 'Beat the giant with a stone'),
    'pt': ('Davi', 'Venceu o gigante com uma pedra'),
  },
  {
    'es': ('Jonatán', 'El mejor amigo de David'),
    'en': ('Jonathan', "David's best friend"),
    'pt': ('Jônatas', 'O melhor amigo de Davi'),
  },
  {
    'es': ('Abigail', 'Llevó comida a David y evitó una matanza'),
    'en': ('Abigail', 'Took food to David and prevented bloodshed'),
    'pt': ('Abigail', 'Levou comida a Davi e evitou uma matança'),
  },
  {
    'es': ('Mefiboset', 'Cojo que comía a la mesa del rey'),
    'en': ('Mephibosheth', "Lame man who ate at the king's table"),
    'pt': ('Mefibosete', 'Coxo que comia à mesa do rei'),
  },
  {
    'es': ('Natán', 'Profeta que reprendió a David'),
    'en': ('Nathan', 'Prophet who rebuked David'),
    'pt': ('Natã', 'Profeta que repreendeu Davi'),
  },
  {
    'es': ('Absalón', 'Quedó colgado de una encina'),
    'en': ('Absalom', 'Got caught in an oak tree'),
    'pt': ('Absalão', 'Ficou preso em um carvalho'),
  },
  {
    'es': ('Salomón', 'Rey con corazón sabio'),
    'en': ('Solomon', 'King with a wise heart'),
    'pt': ('Salomão', 'Rei de coração sábio'),
  },
  {
    'es': ('Templo', 'Casa de Dios que hizo Salomón'),
    'en': ('Temple', 'House of God built by Solomon'),
    'pt': ('Templo', 'Casa de Deus que Salomão fez'),
  },
  {
    'es': ('Acab', 'Rey malvado de Israel'),
    'en': ('Ahab', 'Wicked king of Israel'),
    'pt': ('Acabe', 'Rei mau de Israel'),
  },
  {
    'es': ('Jezabel', 'Reina que servía a Baal'),
    'en': ('Jezebel', 'Queen who served Baal'),
    'pt': ('Jezabel', 'Rainha que servia a Baal'),
  },
  {
    'es': ('Elías', 'Subió al cielo en un torbellino'),
    'en': ('Elijah', 'Went up to heaven in a whirlwind'),
    'pt': ('Elias', 'Subiu ao céu em um redemoinho'),
  },
  {
    'es': ('Eliseo', 'Recogió el manto de su maestro'),
    'en': ('Elisha', "Picked up his master's cloak"),
    'pt': ('Eliseu', 'Pegou o manto do seu mestre'),
  },
  {
    'es': ('Naamán', 'Se sumergió siete veces en el Jordán'),
    'en': ('Naaman', 'Dipped seven times in the Jordan'),
    'pt': ('Naamã', 'Mergulhou sete vezes no Jordão'),
  },
  {
    'es': ('Ezequías', 'Dios le dio quince años más'),
    'en': ('Hezekiah', 'God gave him fifteen more years'),
    'pt': ('Ezequias', 'Deus lhe deu mais quinze anos'),
  },
  {
    'es': ('Josías', 'Fue rey a los ocho años'),
    'en': ('Josiah', 'Became king at eight years old'),
    'pt': ('Josias', 'Foi rei aos oito anos'),
  },
  {
    'es': ('Esdras', 'Escriba experto en la ley de Moisés'),
    'en': ('Ezra', 'Scribe skilled in the law of Moses'),
    'pt': ('Esdras', 'Escriba versado na lei de Moisés'),
  },
  {
    'es': ('Nehemías', 'Reconstruyó los muros de Jerusalén'),
    'en': ('Nehemiah', 'Rebuilt the walls of Jerusalem'),
    'pt': ('Neemias', 'Reconstruiu os muros de Jerusalém'),
  },
  {
    'es': ('Mardoqueo', 'Crió a su prima Ester'),
    'en': ('Mordecai', 'Raised his cousin Esther'),
    'pt': ('Mardoqueu', 'Criou sua prima Ester'),
  },
  {
    'es': ('Ester', 'Huérfana que llegó a ser reina'),
    'en': ('Esther', 'Orphan who became queen'),
    'pt': ('Ester', 'Órfã que se tornou rainha'),
  },
  {
    'es': ('Pastor', 'Cuida y guía a las ovejas'),
    'en': ('Shepherd', 'Cares for and guides the sheep'),
    'pt': ('Pastor', 'Cuida e guia as ovelhas'),
  },
  {
    'es': ('Salmo', 'Canto para alabar a Dios'),
    'en': ('Psalm', 'Song to praise God'),
    'pt': ('Salmo', 'Canto para louvar a Deus'),
  },
  {
    'es': ('Babilonia', 'Junto a sus ríos lloraban los cautivos'),
    'en': ('Babylon', 'By its rivers the captives wept'),
    'pt': ('Babilônia', 'Junto aos seus rios choravam os cativos'),
  },
  {
    'es': ('Eclesiastés', 'Libro que habla del tiempo para cada cosa'),
    'en': ('Ecclesiastes', 'Book about a time for each thing'),
    'pt': ('Eclesiastes', 'Livro que fala do tempo para cada coisa'),
  },
  {
    'es': ('Isaías', 'Profeta que se ofreció para ser enviado'),
    'en': ('Isaiah', 'Prophet who offered to be sent'),
    'pt': ('Isaías', 'Profeta que se ofereceu para ser enviado'),
  },
  {
    'es': ('Trono', 'Isaías vio al Señor sentado allí'),
    'en': ('Throne', 'Isaiah saw the Lord seated there'),
    'pt': ('Trono', 'Isaías viu o Senhor sentado ali'),
  },
  {
    'es': ('Jeremías', 'Decía que era muy joven para hablar'),
    'en': ('Jeremiah', 'Said he was too young to speak'),
    'pt': ('Jeremias', 'Dizia que era muito jovem para falar'),
  },
  {
    'es': ('Profeta', 'Habla de parte de Dios'),
    'en': ('Prophet', 'Speaks on behalf of God'),
    'pt': ('Profeta', 'Fala da parte de Deus'),
  },
  {
    'es': ('Lamentaciones', 'Libro que llora la caída de Jerusalén'),
    'en': ('Lamentations', 'Book that mourns the fall of Jerusalem'),
    'pt': ('Lamentações', 'Livro que chora a queda de Jerusalém'),
  },
  {
    'es': ('Ezequiel', 'Vio un valle de huesos secos'),
    'en': ('Ezekiel', 'Saw a valley of dry bones'),
    'pt': ('Ezequiel', 'Viu um vale de ossos secos'),
  },
  {
    'es': ('Nabucodonosor', 'Rey que hizo una estatua de oro'),
    'en': ('Nebuchadnezzar', 'King who made a golden statue'),
    'pt': ('Nabucodonosor', 'Rei que fez uma estátua de ouro'),
  },
  {
    'es': ('Daniel', 'Lo echaron al foso de los leones'),
    'en': ('Daniel', "Thrown into the lions' den"),
    'pt': ('Daniel', 'Foi lançado na cova dos leões'),
  },
  {
    'es': ('Joel', 'Anunció el derramamiento del Espíritu'),
    'en': ('Joel', 'Foretold the pouring out of the Spirit'),
    'pt': ('Joel', 'Anunciou o derramamento do Espírito'),
  },
  {
    'es': ('Amós', 'Ganadero que Dios llamó a profetizar'),
    'en': ('Amos', 'Herdsman God called to prophesy'),
    'pt': ('Amós', 'Boiadeiro que Deus chamou a profetizar'),
  },
  {
    'es': ('Jonás', 'Pasó tres días dentro de un pez'),
    'en': ('Jonah', 'Spent three days inside a fish'),
    'pt': ('Jonas', 'Passou três dias dentro de um peixe'),
  },
  {
    'es': ('Nínive', 'Ciudad que creyó y ayunó'),
    'en': ('Nineveh', 'City that believed and fasted'),
    'pt': ('Nínive', 'Cidade que creu e jejuou'),
  },
  {
    'es': ('Belén', 'Pueblo pequeño donde nació Jesús'),
    'en': ('Bethlehem', 'Small town where Jesus was born'),
    'pt': ('Belém', 'Cidade pequena onde Jesus nasceu'),
  },
  {
    'es': ('Incienso', 'Regalo de los magos, con oro y mirra'),
    'en': ('Frankincense', 'Gift of the wise men, with gold and myrrh'),
    'pt': ('Incenso', 'Presente dos magos, com ouro e mirra'),
  },
  {
    'es': ('Herodes', 'Rey que se enojó con los magos'),
    'en': ('Herod', 'King furious with the wise men'),
    'pt': ('Herodes', 'Rei que se enfureceu com os magos'),
  },
  {
    'es': ('Jordán', 'Río donde bautizaron a Jesús'),
    'en': ('Jordan', 'River where Jesus was baptized'),
    'pt': ('Jordão', 'Rio onde Jesus foi batizado'),
  },
  {
    'es': ('Desierto', 'Allí fue tentado Jesús'),
    'en': ('Wilderness', 'Where Jesus was tempted'),
    'pt': ('Deserto', 'Ali Jesus foi tentado'),
  },
  {
    'es': ('Galilea', 'Mar donde pescaban Pedro y Andrés'),
    'en': ('Galilee', 'Sea where Peter and Andrew fished'),
    'pt': ('Galileia', 'Mar onde Pedro e André pescavam'),
  },
  {
    'es': ('Red', 'Se rompía de tantos peces'),
    'en': ('Net', 'It was breaking with so many fish'),
    'pt': ('Rede', 'Quase se rompia de tantos peixes'),
  },
  {
    'es': ('Justicia', 'Hacer lo que es recto ante Dios'),
    'en': ('Righteousness', 'Doing what is right before God'),
    'pt': ('Justiça', 'Fazer o que é reto diante de Deus'),
  },
  {
    'es': ('Misericordia', 'Compasión por el que sufre o falla'),
    'en': ('Mercy', 'Compassion for those who suffer or fail'),
    'pt': ('Misericórdia', 'Compaixão por quem sofre ou falha'),
  },
  {
    'es': ('Sal', 'Da sabor y conserva la comida'),
    'en': ('Salt', 'Gives flavor and preserves food'),
    'pt': ('Sal', 'Dá sabor e conserva a comida'),
  },
  {
    'es': ('Luz', 'Lo primero que Dios creó'),
    'en': ('Light', 'The first thing God created'),
    'pt': ('Luz', 'A primeira coisa que Deus criou'),
  },
  {
    'es': ('Pan', 'Jesús lo partió en la última cena'),
    'en': ('Bread', 'Jesus broke it at the last supper'),
    'pt': ('Pão', 'Jesus o partiu na última ceia'),
  },
  {
    'es': ('Vid', 'Planta que da uvas'),
    'en': ('Vine', 'Plant that gives grapes'),
    'pt': ('Videira', 'Planta que dá uvas'),
  },
  {
    'es': ('Centurión', 'Militar romano con gran fe'),
    'en': ('Centurion', 'Roman officer with great faith'),
    'pt': ('Centurião', 'Militar romano de grande fé'),
  },
  {
    'es': ('Mateo', 'Cobraba impuestos y siguió a Jesús'),
    'en': ('Matthew', 'Left his tax booth to follow Jesus'),
    'pt': ('Mateus', 'Cobrava impostos e seguiu Jesus'),
  },
  {
    'es': ('Bartolomé', 'Uno de los doce apóstoles'),
    'en': ('Bartholomew', 'One of the twelve apostles'),
    'pt': ('Bartolomeu', 'Um dos doze apóstolos'),
  },
  {
    'es': ('Mostaza', 'Semilla muy pequeña que crece mucho'),
    'en': ('Mustard', 'Tiny seed that grows large'),
    'pt': ('Mostarda', 'Semente pequenina que cresce muito'),
  },
  {
    'es': ('Levadura', 'Hace crecer toda la masa'),
    'en': ('Yeast', 'Makes all the dough rise'),
    'pt': ('Fermento', 'Faz crescer toda a massa'),
  },
  {
    'es': ('Perla', 'Un mercader vendió todo por ella'),
    'en': ('Pearl', 'A merchant sold everything for it'),
    'pt': ('Pérola', 'Um negociante vendeu tudo por ela'),
  },
  {
    'es': ('Pedro', 'Caminó sobre el agua hacia Jesús'),
    'en': ('Peter', 'Walked on the water toward Jesus'),
    'pt': ('Pedro', 'Andou sobre as águas até Jesus'),
  },
  {
    'es': ('Transfiguración', 'El rostro de Jesús brilló como el sol'),
    'en': ('Transfiguration', "Jesus' face shone like the sun"),
    'pt': ('Transfiguração', 'O rosto de Jesus brilhou como o sol'),
  },
  {
    'es': ('Judas', 'Entregó a Jesús por treinta monedas'),
    'en': ('Judas', 'Betrayed Jesus for thirty coins'),
    'pt': ('Judas', 'Entregou Jesus por trinta moedas'),
  },
  {
    'es': ('Getsemaní', 'Jesús oró allí antes de su arresto'),
    'en': ('Gethsemane', 'Jesus prayed there before his arrest'),
    'pt': ('Getsêmani', 'Jesus orou ali antes de ser preso'),
  },
  {
    'es': ('Caifás', 'Sumo sacerdote que interrogó a Jesús'),
    'en': ('Caiaphas', 'High priest who questioned Jesus'),
    'pt': ('Caifás', 'Sumo sacerdote que interrogou Jesus'),
  },
  {
    'es': ('Barrabás', 'Preso que la gente pidió soltar'),
    'en': ('Barabbas', 'Prisoner the crowd asked to free'),
    'pt': ('Barrabás', 'Preso que o povo pediu para soltar'),
  },
  {
    'es': ('Pilato', 'Se lavó las manos'),
    'en': ('Pilate', 'Washed his hands'),
    'pt': ('Pilatos', 'Lavou as mãos'),
  },
  {
    'es': ('Gólgota', 'Lugar de la Calavera'),
    'en': ('Golgotha', 'Place of the Skull'),
    'pt': ('Gólgota', 'Lugar da Caveira'),
  },
  {
    'es': ('Arimatea', 'Pueblo del José que enterró a Jesús'),
    'en': ('Arimathea', 'Town of the Joseph who buried Jesus'),
    'pt': ('Arimateia', 'Cidade do José que sepultou Jesus'),
  },
  {
    'es': ('Capernaúm', 'Allí bajaron a un paralítico por el techo'),
    'en': ('Capernaum', 'Where a paralyzed man came through the roof'),
    'pt': ('Cafarnaum', 'Ali desceram um paralítico pelo telhado'),
  },
  {
    'es': ('Jairo', 'Rogó por su hija enferma'),
    'en': ('Jairus', 'Begged for his sick daughter'),
    'pt': ('Jairo', 'Rogou por sua filha doente'),
  },
  {
    'es': ('Bartimeo', 'Ciego sentado junto al camino'),
    'en': ('Bartimaeus', 'Blind man sitting by the road'),
    'pt': ('Bartimeu', 'Cego sentado à beira do caminho'),
  },
  {
    'es': ('Crucifixión', 'Así murió Jesús'),
    'en': ('Crucifixion', 'How Jesus died'),
    'pt': ('Crucificação', 'Assim morreu Jesus'),
  },
  {
    'es': ('Zacarías', 'Quedó mudo hasta nacer su hijo'),
    'en': ('Zechariah', 'Was mute until his son was born'),
    'pt': ('Zacarias', 'Ficou mudo até o filho nascer'),
  },
  {
    'es': ('Gabriel', 'Ángel enviado a Nazaret'),
    'en': ('Gabriel', 'Angel sent to Nazareth'),
    'pt': ('Gabriel', 'Anjo enviado a Nazaré'),
  },
  {
    'es': ('María', 'Madre de Jesús'),
    'en': ('Mary', 'Mother of Jesus'),
    'pt': ('Maria', 'Mãe de Jesus'),
  },
  {
    'es': ('Elisabet', 'Madre de Juan el Bautista'),
    'en': ('Elizabeth', 'Mother of John the Baptist'),
    'pt': ('Isabel', 'Mãe de João Batista'),
  },
  {
    'es': ('Pesebre', 'Primera cuna de Jesús'),
    'en': ('Manger', "Jesus' first bed"),
    'pt': ('Manjedoura', 'Primeiro berço de Jesus'),
  },
  {
    'es': ('Ángel', 'Dio buenas noticias a los pastores'),
    'en': ('Angel', 'Gave good news to the shepherds'),
    'pt': ('Anjo', 'Deu boas notícias aos pastores'),
  },
  {
    'es': ('Simeón', 'Tomó al niño Jesús en sus brazos'),
    'en': ('Simeon', 'Took baby Jesus in his arms'),
    'pt': ('Simeão', 'Tomou o menino Jesus nos braços'),
  },
  {
    'es': ('Arrepentimiento', 'Cambio de corazón que da frutos'),
    'en': ('Repentance', 'Change of heart that bears fruit'),
    'pt': ('Arrependimento', 'Mudança de coração que dá frutos'),
  },
  {
    'es': ('Nazaret', 'Pueblo donde se crió Jesús'),
    'en': ('Nazareth', 'Town where Jesus grew up'),
    'pt': ('Nazaré', 'Cidade onde Jesus cresceu'),
  },
  {
    'es': ('Samaritano', 'Ayudó al herido del camino'),
    'en': ('Samaritan', 'Helped the wounded man on the road'),
    'pt': ('Samaritano', 'Ajudou o ferido no caminho'),
  },
  {
    'es': ('Marta', 'Estaba ocupada con muchos quehaceres'),
    'en': ('Martha', 'Was busy with many chores'),
    'pt': ('Marta', 'Estava ocupada com muitos afazeres'),
  },
  {
    'es': ('Discípulo', 'Toma su cruz y sigue a Jesús'),
    'en': ('Disciple', 'Takes up the cross and follows Jesus'),
    'pt': ('Discípulo', 'Toma a sua cruz e segue Jesus'),
  },
  {
    'es': ('Fariseo', 'Oraba dando gracias por no ser como otros'),
    'en': ('Pharisee', 'Thanked God he was not like others'),
    'pt': ('Fariseu', 'Orava grato por não ser como os outros'),
  },
  {
    'es': ('Zaqueo', 'Subió a un árbol para ver a Jesús'),
    'en': ('Zacchaeus', 'Climbed a tree to see Jesus'),
    'pt': ('Zaqueu', 'Subiu em uma árvore para ver Jesus'),
  },
  {
    'es': ('Jerusalén', 'Ciudad por la que lloró Jesús'),
    'en': ('Jerusalem', 'City Jesus wept over'),
    'pt': ('Jerusalém', 'Cidade pela qual Jesus chorou'),
  },
  {
    'es': ('Emaús', 'Dos discípulos iban hacia allá'),
    'en': ('Emmaus', 'Two disciples were walking there'),
    'pt': ('Emaús', 'Dois discípulos iam para lá'),
  },
  {
    'es': ('Cordero', 'Animal que se comía en la Pascua'),
    'en': ('Lamb', 'Animal eaten at Passover'),
    'pt': ('Cordeiro', 'Animal que se comia na Páscoa'),
  },
  {
    'es': ('Andrés', 'Hermano de Simón Pedro'),
    'en': ('Andrew', "Simon Peter's brother"),
    'pt': ('André', 'Irmão de Simão Pedro'),
  },
  {
    'es': ('Nicodemo', 'Visitó a Jesús de noche'),
    'en': ('Nicodemus', 'Visited Jesus at night'),
    'pt': ('Nicodemos', 'Visitou Jesus à noite'),
  },
  {
    'es': ('Samaria', 'Región de la mujer del pozo'),
    'en': ('Samaria', 'Region of the woman at the well'),
    'pt': ('Samaria', 'Região da mulher do poço'),
  },
  {
    'es': ('Betania', 'Aldea de Lázaro, María y Marta'),
    'en': ('Bethany', 'Village of Lazarus, Mary and Martha'),
    'pt': ('Betânia', 'Aldeia de Lázaro, Maria e Marta'),
  },
  {
    'es': ('Resurrección', 'Volver a la vida después de morir'),
    'en': ('Resurrection', 'Coming back to life after death'),
    'pt': ('Ressurreição', 'Voltar à vida depois de morrer'),
  },
  {
    'es': ('Lázaro', 'Salió vivo de su tumba'),
    'en': ('Lazarus', 'Came out of his tomb alive'),
    'pt': ('Lázaro', 'Saiu vivo do túmulo'),
  },
  {
    'es': ('Consolador', 'Otro nombre del Espíritu Santo'),
    'en': ('Comforter', 'Another name for the Holy Spirit'),
    'pt': ('Consolador', 'Outro nome do Espírito Santo'),
  },
  {
    'es': ('Malco', 'Pedro le cortó la oreja'),
    'en': ('Malchus', 'Peter cut off his ear'),
    'pt': ('Malco', 'Pedro cortou a orelha dele'),
  },
  {
    'es': ('Cruz', 'Jesús la cargó hasta el Calvario'),
    'en': ('Cross', 'Jesus carried it to Calvary'),
    'pt': ('Cruz', 'Jesus a carregou até o Calvário'),
  },
  {
    'es': ('Tomás', 'Quiso ver y tocar para creer'),
    'en': ('Thomas', 'Wanted to see and touch to believe'),
    'pt': ('Tomé', 'Quis ver e tocar para crer'),
  },
  {
    'es': ('Pentecostés', 'Día en que vino el Espíritu Santo'),
    'en': ('Pentecost', 'Day the Holy Spirit came'),
    'pt': ('Pentecostes', 'Dia em que veio o Espírito Santo'),
  },
  {
    'es': ('Bernabé', 'Su nombre significa: hijo de consolación'),
    'en': ('Barnabas', 'His name means: son of encouragement'),
    'pt': ('Barnabé', 'Seu nome significa: filho da consolação'),
  },
  {
    'es': ('Mesopotamia', 'Allí vivía Abraham cuando Dios lo llamó'),
    'en': ('Mesopotamia', 'Abraham lived there when God called him'),
    'pt': ('Mesopotâmia', 'Ali vivia Abraão quando Deus o chamou'),
  },
  {
    'es': ('Esteban', 'Oraba mientras lo apedreaban'),
    'en': ('Stephen', 'Prayed while being stoned'),
    'pt': ('Estêvão', 'Orava enquanto o apedrejavam'),
  },
  {
    'es': ('Felipe', 'Le explicó las Escrituras a un etíope'),
    'en': ('Philip', 'Explained Scripture to an Ethiopian'),
    'pt': ('Filipe', 'Explicou as Escrituras a um etíope'),
  },
  {
    'es': ('Damasco', 'Saulo iba hacia esa ciudad'),
    'en': ('Damascus', 'Saul was on his way to that city'),
    'pt': ('Damasco', 'Saulo ia para essa cidade'),
  },
  {
    'es': ('Dorcas', 'Hacía ropa y ayudaba a los pobres'),
    'en': ('Dorcas', 'Made clothes and helped the poor'),
    'pt': ('Dorcas', 'Fazia roupas e ajudava os pobres'),
  },
  {
    'es': ('Cornelio', 'Centurión de Cesarea que oraba siempre'),
    'en': ('Cornelius', 'Praying centurion from Caesarea'),
    'pt': ('Cornélio', 'Centurião de Cesareia que sempre orava'),
  },
  {
    'es': ('Pablo', 'Antes se llamaba Saulo'),
    'en': ('Paul', 'Was also called Saul'),
    'pt': ('Paulo', 'Também se chamava Saulo'),
  },
  {
    'es': ('Lidia', 'Vendía telas de púrpura'),
    'en': ('Lydia', 'Sold purple cloth'),
    'pt': ('Lídia', 'Vendia tecidos de púrpura'),
  },
  {
    'es': ('Silas', 'Cantó con Pablo en la cárcel'),
    'en': ('Silas', 'Sang with Paul in prison'),
    'pt': ('Silas', 'Cantou com Paulo na prisão'),
  },
  {
    'es': ('Priscila', 'Hacía tiendas con Aquila'),
    'en': ('Priscilla', 'Made tents with Aquila'),
    'pt': ('Priscila', 'Fazia tendas com Áquila'),
  },
  {
    'es': ('Éfeso', 'Ciudad de la diosa Diana'),
    'en': ('Ephesus', 'City of the goddess Artemis'),
    'pt': ('Éfeso', 'Cidade da deusa Diana'),
  },
  {
    'es': ('Eutico', 'Se durmió y cayó por la ventana'),
    'en': ('Eutychus', 'Fell asleep and out of the window'),
    'pt': ('Êutico', 'Dormiu e caiu da janela'),
  },
  {
    'es': ('Evangelista', 'Anuncia las buenas nuevas'),
    'en': ('Evangelist', 'Announces the good news'),
    'pt': ('Evangelista', 'Anuncia as boas novas'),
  },
  {
    'es': ('Justificación', 'Ser declarado justo ante Dios'),
    'en': ('Justification', 'Being declared right before God'),
    'pt': ('Justificação', 'Ser declarado justo diante de Deus'),
  },
  {
    'es': ('Tribulación', 'Tiempo de gran sufrimiento'),
    'en': ('Tribulation', 'Time of great suffering'),
    'pt': ('Tribulação', 'Tempo de grande sofrimento'),
  },
  {
    'es': ('Corintios', 'Pablo les escribió sobre el amor'),
    'en': ('Corinthians', 'Paul wrote to them about love'),
    'pt': ('Coríntios', 'Paulo escreveu a eles sobre o amor'),
  },
  {
    'es': ('Trompeta', 'La última anunciará la resurrección'),
    'en': ('Trumpet', 'The last one will raise the dead'),
    'pt': ('Trombeta', 'A última anunciará a ressurreição'),
  },
  {
    'es': ('Reconciliación', 'Volver a estar en paz con Dios'),
    'en': ('Reconciliation', 'Being at peace with God again'),
    'pt': ('Reconciliação', 'Voltar a estar em paz com Deus'),
  },
  {
    'es': ('Mansedumbre', 'Fruto del Espíritu, junto a la templanza'),
    'en': ('Gentleness', 'Fruit of the Spirit, next to self-control'),
    'pt': ('Mansidão', 'Fruto do Espírito, junto ao domínio próprio'),
  },
  {
    'es': ('Gracia', 'Favor de Dios que nadie merece'),
    'en': ('Grace', "God's favor that no one deserves"),
    'pt': ('Graça', 'Favor de Deus que ninguém merece'),
  },
  {
    'es': ('Filipenses', 'Carta alegre que Pablo escribió preso'),
    'en': ('Philippians', 'Joyful letter Paul wrote in prison'),
    'pt': ('Filipenses', 'Carta alegre que Paulo escreveu preso'),
  },
  {
    'es': ('Santificación', 'La voluntad de Dios: ser apartados para él'),
    'en': ('Sanctification', "God's will: being set apart for him"),
    'pt': ('Santificação', 'A vontade de Deus: ser separados para ele'),
  },
  {
    'es': ('Arcángel', 'Su voz sonará cuando vuelva el Señor'),
    'en': ('Archangel', 'His voice will sound when the Lord returns'),
    'pt': ('Arcanjo', 'Sua voz soará quando o Senhor voltar'),
  },
  {
    'es': ('Tesalonicenses', 'Pablo les escribió dos cartas'),
    'en': ('Thessalonians', 'Paul wrote two letters to them'),
    'pt': ('Tessalonicenses', 'Paulo escreveu duas cartas a eles'),
  },
  {
    'es': ('Timoteo', 'Nieto de Loida e hijo de Eunice'),
    'en': ('Timothy', 'Grandson of Lois and son of Eunice'),
    'pt': ('Timóteo', 'Neto de Loide e filho de Eunice'),
  },
  {
    'es': ('Sacerdote', 'Ofrecía sacrificios por el pueblo'),
    'en': ('Priest', 'Offered sacrifices for the people'),
    'pt': ('Sacerdote', 'Oferecia sacrifícios pelo povo'),
  },
  {
    'es': ('Perseverancia', 'Seguir firme sin rendirse'),
    'en': ('Perseverance', 'Standing firm without giving up'),
    'pt': ('Perseverança', 'Seguir firme sem desistir'),
  },
  {
    'es': ('Sabiduría', 'Salomón se la pidió a Dios'),
    'en': ('Wisdom', 'Solomon asked God for it'),
    'pt': ('Sabedoria', 'Salomão a pediu a Deus'),
  },
  {
    'es': ('Apocalipsis', 'Último libro de la Biblia'),
    'en': ('Revelation', 'Last book of the Bible'),
    'pt': ('Apocalipse', 'Último livro da Bíblia'),
  },
  {
    'es': ('Patmos', 'Isla donde Juan tuvo visiones'),
    'en': ('Patmos', 'Island where John saw visions'),
    'pt': ('Patmos', 'Ilha onde João teve visões'),
  },
  {
    'es': ('Filadelfia', 'Iglesia con una puerta abierta'),
    'en': ('Philadelphia', 'Church with an open door'),
    'pt': ('Filadélfia', 'Igreja com uma porta aberta'),
  },
  {
    'es': ('Laodicea', 'Iglesia tibia, ni fría ni caliente'),
    'en': ('Laodicea', 'Lukewarm church, neither hot nor cold'),
    'pt': ('Laodiceia', 'Igreja morna, nem fria nem quente'),
  },
  {
    'es': ('Armagedón', 'Lugar de la batalla final'),
    'en': ('Armageddon', 'Place of the final battle'),
    'pt': ('Armagedom', 'Lugar da batalha final'),
  },
  {
    'es': ('Amén', 'Última palabra de la Biblia'),
    'en': ('Amen', 'Last word of the Bible'),
    'pt': ('Amém', 'Última palavra da Bíblia'),
  },
];
