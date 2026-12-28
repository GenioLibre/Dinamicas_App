/// Palabras de Descífralo. La pista también es la frase que se lee al final.
/// El nivel sale de la cantidad de letras, así que cambia con el idioma.
class ScrambleEntry {
  /// Libro, capítulo y versículo: `GEN 14:18`.
  final String reference;

  /// Palabra y pista en cada idioma.
  final Map<String, (String word, String hint)> texts;

  const ScrambleEntry(this.reference, this.texts);
}

const scrambleEntries = [
  ScrambleEntry('GEN 3:20', {
    'es': ('Eva', 'Madre de todos los vivientes'),
    'en': ('Eve', 'Mother of all the living'),
    'pt': ('Eva', 'Mãe de todos os viventes'),
  }),
  ScrambleEntry('GEN 2:7', {
    'es': ('Adán', 'Formado del polvo de la tierra'),
    'en': ('Adam', 'Formed from the dust of the ground'),
    'pt': ('Adão', 'Formado do pó da terra'),
  }),
  ScrambleEntry('GEN 4:8', {
    'es': ('Caín', 'Mató a su hermano en el campo'),
    'en': ('Cain', 'Killed his brother in the field'),
    'pt': ('Caim', 'Matou o irmão no campo'),
  }),
  ScrambleEntry('GEN 4:4', {
    'es': ('Abel', 'Dios miró con agrado su ofrenda'),
    'en': ('Abel', 'God looked with favor on his offering'),
    'pt': ('Abel', 'Deus se agradou da sua oferta'),
  }),
  ScrambleEntry('GEN 5:24', {
    'es': ('Enoc', 'Caminó con Dios, y Dios se lo llevó'),
    'en': ('Enoch', 'Walked with God, and God took him'),
    'pt': ('Enoque', 'Andou com Deus, e Deus o levou'),
  }),
  ScrambleEntry('GEN 5:27', {
    'es': ('Matusalén', 'Vivió 969 años'),
    'en': ('Methuselah', 'Lived 969 years'),
    'pt': ('Matusalém', 'Viveu 969 anos'),
  }),
  ScrambleEntry('GEN 6:14', {
    'es': ('Noé', 'Construyó un arca de madera'),
    'en': ('Noah', 'Built an ark of wood'),
    'pt': ('Noé', 'Construiu uma arca de madeira'),
  }),
  ScrambleEntry('GEN 7:17', {
    'es': ('Diluvio', 'Cuarenta días de agua sobre la tierra'),
    'en': ('Flood', 'Forty days of water on the earth'),
    'pt': ('Dilúvio', 'Quarenta dias de água sobre a terra'),
  }),
  ScrambleEntry('GEN 8:20', {
    'es': ('Altar', 'Noé hizo uno al salir del arca'),
    'en': ('Altar', 'Noah built one after leaving the ark'),
    'pt': ('Altar', 'Noé fez um ao sair da arca'),
  }),
  ScrambleEntry('GEN 2:8', {
    'es': ('Edén', 'El huerto que Dios plantó'),
    'en': ('Eden', 'The garden God planted'),
    'pt': ('Éden', 'O jardim que Deus plantou'),
  }),
  ScrambleEntry('GEN 11:9', {
    'es': ('Babel', 'Ciudad donde se confundieron las lenguas'),
    'en': ('Babel', 'City where languages were confused'),
    'pt': ('Babel', 'Cidade onde as línguas foram confundidas'),
  }),
  ScrambleEntry('GEN 14:18', {
    'es': ('Melquisedec', 'Rey de Salem y sacerdote'),
    'en': ('Melchizedek', 'King of Salem and priest'),
    'pt': ('Melquisedeque', 'Rei de Salém e sacerdote'),
  }),
  ScrambleEntry('GEN 17:5', {
    'es': ('Abraham', 'Padre de muchas naciones'),
    'en': ('Abraham', 'Father of many nations'),
    'pt': ('Abraão', 'Pai de muitas nações'),
  }),
  ScrambleEntry('GEN 21:2', {
    'es': ('Sara', 'Tuvo un hijo en su vejez'),
    'en': ('Sarah', 'Had a son in her old age'),
    'pt': ('Sara', 'Teve um filho na velhice'),
  }),
  ScrambleEntry('GEN 16:15', {
    'es': ('Agar', 'Madre de Ismael'),
    'en': ('Hagar', 'Mother of Ishmael'),
    'pt': ('Agar', 'Mãe de Ismael'),
  }),
  ScrambleEntry('GEN 16:11', {
    'es': ('Ismael', 'Su nombre significa: Dios oye'),
    'en': ('Ishmael', 'His name means: God hears'),
    'pt': ('Ismael', 'Seu nome significa: Deus ouve'),
  }),
  ScrambleEntry('GEN 17:8', {
    'es': ('Canaán', 'La tierra prometida'),
    'en': ('Canaan', 'The promised land'),
    'pt': ('Canaã', 'A terra prometida'),
  }),
  ScrambleEntry('GEN 19:24', {
    'es': ('Sodoma', 'Ciudad destruida con fuego y azufre'),
    'en': ('Sodom', 'City destroyed by fire and sulfur'),
    'pt': ('Sodoma', 'Cidade destruída com fogo e enxofre'),
  }),
  ScrambleEntry('GEN 22:9', {
    'es': ('Isaac', 'Su padre lo puso sobre el altar'),
    'en': ('Isaac', 'His father laid him on the altar'),
    'pt': ('Isaque', 'Seu pai o colocou sobre o altar'),
  }),
  ScrambleEntry('GEN 24:19', {
    'es': ('Rebeca', 'Dio agua a los camellos'),
    'en': ('Rebekah', 'Drew water for the camels'),
    'pt': ('Rebeca', 'Deu água aos camelos'),
  }),
  ScrambleEntry('GEN 25:33', {
    'es': ('Esaú', 'Vendió su primogenitura por comida'),
    'en': ('Esau', 'Sold his birthright for a meal'),
    'pt': ('Esaú', 'Vendeu sua primogenitura por comida'),
  }),
  ScrambleEntry('GEN 28:12', {
    'es': ('Jacob', 'Soñó con una escalera al cielo'),
    'en': ('Jacob', 'Dreamed of a ladder to heaven'),
    'pt': ('Jacó', 'Sonhou com uma escada até o céu'),
  }),
  ScrambleEntry('GEN 29:20', {
    'es': ('Raquel', 'Jacob trabajó siete años por ella'),
    'en': ('Rachel', 'Jacob worked seven years for her'),
    'pt': ('Raquel', 'Jacó trabalhou sete anos por ela'),
  }),
  ScrambleEntry('GEN 37:3', {
    'es': ('José', 'Su padre le hizo una túnica especial'),
    'en': ('Joseph', 'His father made him a special robe'),
    'pt': ('José', 'Seu pai lhe fez uma túnica especial'),
  }),
  ScrambleEntry('GEN 35:18', {
    'es': ('Benjamín', 'El hijo menor de Jacob'),
    'en': ('Benjamin', "Jacob's youngest son"),
    'pt': ('Benjamim', 'O filho mais novo de Jacó'),
  }),
  ScrambleEntry('EXO 3:4', {
    'es': ('Moisés', 'Dios lo llamó desde una zarza'),
    'en': ('Moses', 'God called him from a bush'),
    'pt': ('Moisés', 'Deus o chamou de uma sarça'),
  }),
  ScrambleEntry('EXO 4:14', {
    'es': ('Aarón', 'Habló por su hermano ante el pueblo'),
    'en': ('Aaron', 'Spoke for his brother to the people'),
    'pt': ('Arão', 'Falou pelo irmão diante do povo'),
  }),
  ScrambleEntry('EXO 15:20', {
    'es': ('Miriam', 'Danzó con un pandero tras cruzar el mar'),
    'en': ('Miriam', 'Danced with a tambourine after the sea'),
    'pt': ('Miriã', 'Dançou com um tamborim após o mar'),
  }),
  ScrambleEntry('EXO 5:2', {
    'es': ('Faraón', 'No quiso dejar ir a Israel'),
    'en': ('Pharaoh', 'Refused to let Israel go'),
    'pt': ('Faraó', 'Não quis deixar Israel ir'),
  }),
  ScrambleEntry('EXO 20:2', {
    'es': ('Egipto', 'Tierra donde Israel fue esclavo'),
    'en': ('Egypt', 'Land where Israel was enslaved'),
    'pt': ('Egito', 'Terra onde Israel foi escravo'),
  }),
  ScrambleEntry('EXO 16:31', {
    'es': ('Maná', 'Pan del cielo en el desierto'),
    'en': ('Manna', 'Bread from heaven in the desert'),
    'pt': ('Maná', 'Pão do céu no deserto'),
  }),
  ScrambleEntry('EXO 19:20', {
    'es': ('Sinaí', 'Monte donde bajó el Señor'),
    'en': ('Sinai', 'Mountain where the Lord came down'),
    'pt': ('Sinai', 'Monte onde o Senhor desceu'),
  }),
  ScrambleEntry('EXO 34:28', {
    'es': ('Mandamientos', 'Diez, escritos en tablas'),
    'en': ('Commandments', 'Ten, written on tablets'),
    'pt': ('Mandamentos', 'Dez, escritos em tábuas'),
  }),
  ScrambleEntry('EXO 26:1', {
    'es': ('Tabernáculo', 'Santuario hecho de cortinas'),
    'en': ('Tabernacle', 'Sanctuary made of curtains'),
    'pt': ('Tabernáculo', 'Santuário feito de cortinas'),
  }),
  ScrambleEntry('EXO 25:31', {
    'es': ('Candelabro', 'De oro puro, con seis brazos'),
    'en': ('Lampstand', 'Of pure gold, with six branches'),
    'pt': ('Candelabro', 'De ouro puro, com seis braços'),
  }),
  ScrambleEntry('NUM 14:24', {
    'es': ('Caleb', 'Espía que siguió fielmente a Dios'),
    'en': ('Caleb', 'Spy who followed God faithfully'),
    'pt': ('Calebe', 'Espia que seguiu a Deus fielmente'),
  }),
  ScrambleEntry('DEU 6:5', {
    'es': ('Deuteronomio', 'Quinto libro de la Biblia'),
    'en': ('Deuteronomy', 'Fifth book of the Bible'),
    'pt': ('Deuteronômio', 'Quinto livro da Bíblia'),
  }),
  ScrambleEntry('JOS 1:2', {
    'es': ('Josué', 'Guió al pueblo después de Moisés'),
    'en': ('Joshua', 'Led the people after Moses'),
    'pt': ('Josué', 'Guiou o povo depois de Moisés'),
  }),
  ScrambleEntry('JOS 2:1', {
    'es': ('Rahab', 'Escondió a los espías'),
    'en': ('Rahab', 'Hid the spies'),
    'pt': ('Raabe', 'Escondeu os espias'),
  }),
  ScrambleEntry('JOS 6:20', {
    'es': ('Jericó', 'Sus muros cayeron'),
    'en': ('Jericho', 'Its walls fell down'),
    'pt': ('Jericó', 'Seus muros caíram'),
  }),
  ScrambleEntry('JDG 4:4', {
    'es': ('Débora', 'Profetisa que juzgaba a Israel'),
    'en': ('Deborah', 'Prophetess who judged Israel'),
    'pt': ('Débora', 'Profetisa que julgava Israel'),
  }),
  ScrambleEntry('JDG 7:7', {
    'es': ('Gedeón', 'Venció con trescientos hombres'),
    'en': ('Gideon', 'Won with three hundred men'),
    'pt': ('Gideão', 'Venceu com trezentos homens'),
  }),
  ScrambleEntry('JDG 16:17', {
    'es': ('Sansón', 'Su secreto estaba en su cabello'),
    'en': ('Samson', 'His secret was in his hair'),
    'pt': ('Sansão', 'Seu segredo estava no cabelo'),
  }),
  ScrambleEntry('JDG 16:19', {
    'es': ('Dalila', 'Hizo dormir al hombre más fuerte'),
    'en': ('Delilah', 'Put the strongest man to sleep'),
    'pt': ('Dalila', 'Fez dormir o homem mais forte'),
  }),
  ScrambleEntry('RUT 1:16', {
    'es': ('Rut', 'Tu pueblo será mi pueblo'),
    'en': ('Ruth', 'Your people will be my people'),
    'pt': ('Rute', 'O teu povo será o meu povo'),
  }),
  ScrambleEntry('RUT 1:22', {
    'es': ('Noemí', 'Volvió de Moab con su nuera'),
    'en': ('Naomi', 'Returned from Moab with her daughter-in-law'),
    'pt': ('Noemi', 'Voltou de Moabe com a nora'),
  }),
  ScrambleEntry('RUT 4:13', {
    'es': ('Booz', 'Se casó con Rut'),
    'en': ('Boaz', 'Married Ruth'),
    'pt': ('Boaz', 'Casou-se com Rute'),
  }),
  ScrambleEntry('1SA 1:20', {
    'es': ('Ana', 'Oró por un hijo y nació Samuel'),
    'en': ('Hannah', 'Prayed for a son, and Samuel was born'),
    'pt': ('Ana', 'Orou por um filho e nasceu Samuel'),
  }),
  ScrambleEntry('1SA 3:10', {
    'es': ('Samuel', 'Habla, que tu siervo oye'),
    'en': ('Samuel', 'Speak, for your servant is listening'),
    'pt': ('Samuel', 'Fala, que o teu servo ouve'),
  }),
  ScrambleEntry('1SA 10:1', {
    'es': ('Saúl', 'Primer rey de Israel'),
    'en': ('Saul', 'First king of Israel'),
    'pt': ('Saul', 'Primeiro rei de Israel'),
  }),
  ScrambleEntry('1SA 17:1', {
    'es': ('Filisteos', 'Pueblo enemigo de Israel'),
    'en': ('Philistines', 'Enemy people of Israel'),
    'pt': ('Filisteus', 'Povo inimigo de Israel'),
  }),
  ScrambleEntry('1SA 17:4', {
    'es': ('Goliat', 'Gigante de Gat'),
    'en': ('Goliath', 'Giant from Gath'),
    'pt': ('Golias', 'Gigante de Gate'),
  }),
  ScrambleEntry('1SA 17:40', {
    'es': ('Honda', 'El arma de David'),
    'en': ('Sling', "David's weapon"),
    'pt': ('Funda', 'A arma de Davi'),
  }),
  ScrambleEntry('1SA 17:50', {
    'es': ('David', 'Venció al gigante con una piedra'),
    'en': ('David', 'Beat the giant with a stone'),
    'pt': ('Davi', 'Venceu o gigante com uma pedra'),
  }),
  ScrambleEntry('1SA 18:3', {
    'es': ('Jonatán', 'El mejor amigo de David'),
    'en': ('Jonathan', "David's best friend"),
    'pt': ('Jônatas', 'O melhor amigo de Davi'),
  }),
  ScrambleEntry('1SA 25:18', {
    'es': ('Abigail', 'Llevó comida a David y evitó una matanza'),
    'en': ('Abigail', 'Took food to David and prevented bloodshed'),
    'pt': ('Abigail', 'Levou comida a Davi e evitou uma matança'),
  }),
  ScrambleEntry('2SA 9:13', {
    'es': ('Mefiboset', 'Cojo que comía a la mesa del rey'),
    'en': ('Mephibosheth', "Lame man who ate at the king's table"),
    'pt': ('Mefibosete', 'Coxo que comia à mesa do rei'),
  }),
  ScrambleEntry('2SA 12:7', {
    'es': ('Natán', 'Profeta que reprendió a David'),
    'en': ('Nathan', 'Prophet who rebuked David'),
    'pt': ('Natã', 'Profeta que repreendeu Davi'),
  }),
  ScrambleEntry('2SA 18:9', {
    'es': ('Absalón', 'Quedó colgado de una encina'),
    'en': ('Absalom', 'Got caught in an oak tree'),
    'pt': ('Absalão', 'Ficou preso em um carvalho'),
  }),
  ScrambleEntry('1KI 3:12', {
    'es': ('Salomón', 'Rey con corazón sabio'),
    'en': ('Solomon', 'King with a wise heart'),
    'pt': ('Salomão', 'Rei de coração sábio'),
  }),
  ScrambleEntry('1KI 6:14', {
    'es': ('Templo', 'Casa de Dios que hizo Salomón'),
    'en': ('Temple', 'House of God built by Solomon'),
    'pt': ('Templo', 'Casa de Deus que Salomão fez'),
  }),
  ScrambleEntry('1KI 16:30', {
    'es': ('Acab', 'Rey malvado de Israel'),
    'en': ('Ahab', 'Wicked king of Israel'),
    'pt': ('Acabe', 'Rei mau de Israel'),
  }),
  ScrambleEntry('1KI 16:31', {
    'es': ('Jezabel', 'Reina que servía a Baal'),
    'en': ('Jezebel', 'Queen who served Baal'),
    'pt': ('Jezabel', 'Rainha que servia a Baal'),
  }),
  ScrambleEntry('2KI 2:11', {
    'es': ('Elías', 'Subió al cielo en un torbellino'),
    'en': ('Elijah', 'Went up to heaven in a whirlwind'),
    'pt': ('Elias', 'Subiu ao céu em um redemoinho'),
  }),
  ScrambleEntry('2KI 2:13', {
    'es': ('Eliseo', 'Recogió el manto de su maestro'),
    'en': ('Elisha', "Picked up his master's cloak"),
    'pt': ('Eliseu', 'Pegou o manto do seu mestre'),
  }),
  ScrambleEntry('2KI 5:14', {
    'es': ('Naamán', 'Se sumergió siete veces en el Jordán'),
    'en': ('Naaman', 'Dipped seven times in the Jordan'),
    'pt': ('Naamã', 'Mergulhou sete vezes no Jordão'),
  }),
  ScrambleEntry('2KI 20:6', {
    'es': ('Ezequías', 'Dios le dio quince años más'),
    'en': ('Hezekiah', 'God gave him fifteen more years'),
    'pt': ('Ezequias', 'Deus lhe deu mais quinze anos'),
  }),
  ScrambleEntry('2KI 22:1', {
    'es': ('Josías', 'Fue rey a los ocho años'),
    'en': ('Josiah', 'Became king at eight years old'),
    'pt': ('Josias', 'Foi rei aos oito anos'),
  }),
  ScrambleEntry('EZR 7:6', {
    'es': ('Esdras', 'Escriba experto en la ley de Moisés'),
    'en': ('Ezra', 'Scribe skilled in the law of Moses'),
    'pt': ('Esdras', 'Escriba versado na lei de Moisés'),
  }),
  ScrambleEntry('NEH 2:17', {
    'es': ('Nehemías', 'Reconstruyó los muros de Jerusalén'),
    'en': ('Nehemiah', 'Rebuilt the walls of Jerusalem'),
    'pt': ('Neemias', 'Reconstruiu os muros de Jerusalém'),
  }),
  ScrambleEntry('EST 2:7', {
    'es': ('Mardoqueo', 'Crió a su prima Ester'),
    'en': ('Mordecai', 'Raised his cousin Esther'),
    'pt': ('Mardoqueu', 'Criou sua prima Ester'),
  }),
  ScrambleEntry('EST 2:17', {
    'es': ('Ester', 'Huérfana que llegó a ser reina'),
    'en': ('Esther', 'Orphan who became queen'),
    'pt': ('Ester', 'Órfã que se tornou rainha'),
  }),
  ScrambleEntry('PSA 23:1', {
    'es': ('Pastor', 'El Señor lo es, nada me faltará'),
    'en': ('Shepherd', 'The Lord is mine, I lack nothing'),
    'pt': ('Pastor', 'O Senhor é o meu, nada me faltará'),
  }),
  ScrambleEntry('PSA 95:2', {
    'es': ('Salmo', 'Canto para alabar a Dios'),
    'en': ('Psalm', 'Song to praise God'),
    'pt': ('Salmo', 'Canto para louvar a Deus'),
  }),
  ScrambleEntry('PSA 137:1', {
    'es': ('Babilonia', 'Junto a sus ríos lloraban los cautivos'),
    'en': ('Babylon', 'By its rivers the captives wept'),
    'pt': ('Babilônia', 'Junto aos seus rios choravam os cativos'),
  }),
  ScrambleEntry('ECC 3:1', {
    'es': ('Eclesiastés', 'Libro que dice: todo tiene su tiempo'),
    'en': ('Ecclesiastes', 'Book that says there is a time for everything'),
    'pt': ('Eclesiastes', 'Livro que diz: tudo tem o seu tempo'),
  }),
  ScrambleEntry('ISA 6:8', {
    'es': ('Isaías', 'Heme aquí, envíame a mí'),
    'en': ('Isaiah', 'Here am I. Send me!'),
    'pt': ('Isaías', 'Eis-me aqui, envia-me a mim'),
  }),
  ScrambleEntry('ISA 6:1', {
    'es': ('Trono', 'Isaías vio al Señor sentado allí'),
    'en': ('Throne', 'Isaiah saw the Lord seated there'),
    'pt': ('Trono', 'Isaías viu o Senhor sentado ali'),
  }),
  ScrambleEntry('JER 1:6', {
    'es': ('Jeremías', 'Decía que era muy joven para hablar'),
    'en': ('Jeremiah', 'Said he was too young to speak'),
    'pt': ('Jeremias', 'Dizia que era muito jovem para falar'),
  }),
  ScrambleEntry('JER 1:5', {
    'es': ('Profeta', 'Habla de parte de Dios'),
    'en': ('Prophet', 'Speaks on behalf of God'),
    'pt': ('Profeta', 'Fala da parte de Deus'),
  }),
  ScrambleEntry('LAM 3:23', {
    'es': ('Lamentaciones', 'Libro que llora la caída de Jerusalén'),
    'en': ('Lamentations', 'Book that mourns the fall of Jerusalem'),
    'pt': ('Lamentações', 'Livro que chora a queda de Jerusalém'),
  }),
  ScrambleEntry('EZK 37:1', {
    'es': ('Ezequiel', 'Vio un valle de huesos secos'),
    'en': ('Ezekiel', 'Saw a valley of dry bones'),
    'pt': ('Ezequiel', 'Viu um vale de ossos secos'),
  }),
  ScrambleEntry('DAN 3:1', {
    'es': ('Nabucodonosor', 'Rey que hizo una estatua de oro'),
    'en': ('Nebuchadnezzar', 'King who made a golden statue'),
    'pt': ('Nabucodonosor', 'Rei que fez uma estátua de ouro'),
  }),
  ScrambleEntry('DAN 6:16', {
    'es': ('Daniel', 'Lo echaron al foso de los leones'),
    'en': ('Daniel', "Thrown into the lions' den"),
    'pt': ('Daniel', 'Foi lançado na cova dos leões'),
  }),
  ScrambleEntry('JOL 2:28', {
    'es': ('Joel', 'Anunció el derramamiento del Espíritu'),
    'en': ('Joel', 'Foretold the pouring out of the Spirit'),
    'pt': ('Joel', 'Anunciou o derramamento do Espírito'),
  }),
  ScrambleEntry('AMO 7:14', {
    'es': ('Amós', 'Ganadero que Dios llamó a profetizar'),
    'en': ('Amos', 'Herdsman God called to prophesy'),
    'pt': ('Amós', 'Boiadeiro que Deus chamou a profetizar'),
  }),
  ScrambleEntry('JON 1:17', {
    'es': ('Jonás', 'Pasó tres días dentro de un pez'),
    'en': ('Jonah', 'Spent three days inside a fish'),
    'pt': ('Jonas', 'Passou três dias dentro de um peixe'),
  }),
  ScrambleEntry('JON 3:5', {
    'es': ('Nínive', 'Ciudad que creyó y ayunó'),
    'en': ('Nineveh', 'City that believed and fasted'),
    'pt': ('Nínive', 'Cidade que creu e jejuou'),
  }),
  ScrambleEntry('MIC 5:2', {
    'es': ('Belén', 'Pueblo pequeño donde nació Jesús'),
    'en': ('Bethlehem', 'Small town where Jesus was born'),
    'pt': ('Belém', 'Cidade pequena onde Jesus nasceu'),
  }),
  ScrambleEntry('MAT 2:11', {
    'es': ('Incienso', 'Regalo de los magos, con oro y mirra'),
    'en': ('Frankincense', 'Gift of the wise men, with gold and myrrh'),
    'pt': ('Incenso', 'Presente dos magos, com ouro e mirra'),
  }),
  ScrambleEntry('MAT 2:16', {
    'es': ('Herodes', 'Rey que se enojó con los magos'),
    'en': ('Herod', 'King furious with the wise men'),
    'pt': ('Herodes', 'Rei que se enfureceu com os magos'),
  }),
  ScrambleEntry('MAT 3:13', {
    'es': ('Jordán', 'Río donde bautizaron a Jesús'),
    'en': ('Jordan', 'River where Jesus was baptized'),
    'pt': ('Jordão', 'Rio onde Jesus foi batizado'),
  }),
  ScrambleEntry('MAT 4:1', {
    'es': ('Desierto', 'Allí fue tentado Jesús'),
    'en': ('Wilderness', 'Where Jesus was tempted'),
    'pt': ('Deserto', 'Ali Jesus foi tentado'),
  }),
  ScrambleEntry('MAT 4:18', {
    'es': ('Galilea', 'Mar donde pescaban Pedro y Andrés'),
    'en': ('Galilee', 'Sea where Peter and Andrew fished'),
    'pt': ('Galileia', 'Mar onde Pedro e André pescavam'),
  }),
  ScrambleEntry('LUK 5:6', {
    'es': ('Red', 'Se rompía de tantos peces'),
    'en': ('Net', 'It was breaking with so many fish'),
    'pt': ('Rede', 'Quase se rompia de tantos peixes'),
  }),
  ScrambleEntry('MAT 5:6', {
    'es': ('Justicia', 'Dichosos los que tienen hambre de ella'),
    'en': ('Righteousness', 'Blessed are those who hunger for it'),
    'pt': ('Justiça', 'Felizes os que têm fome dela'),
  }),
  ScrambleEntry('MAT 5:7', {
    'es': ('Misericordia', 'La alcanzarán quienes la dan'),
    'en': ('Mercy', 'Those who give it will receive it'),
    'pt': ('Misericórdia', 'Quem a dá também a alcançará'),
  }),
  ScrambleEntry('MAT 5:13', {
    'es': ('Sal', 'Ustedes lo son para la tierra'),
    'en': ('Salt', 'You are this to the earth'),
    'pt': ('Sal', 'Vocês são isto para a terra'),
  }),
  ScrambleEntry('JHN 8:12', {
    'es': ('Luz', 'Jesús lo es para el mundo'),
    'en': ('Light', 'Jesus is this to the world'),
    'pt': ('Luz', 'Jesus é isto para o mundo'),
  }),
  ScrambleEntry('JHN 6:35', {
    'es': ('Pan', 'Jesús es el de vida'),
    'en': ('Bread', 'Jesus is the one of life'),
    'pt': ('Pão', 'Jesus é o da vida'),
  }),
  ScrambleEntry('JHN 15:5', {
    'es': ('Vid', 'Jesús lo es, y nosotros las ramas'),
    'en': ('Vine', 'Jesus is this, and we are the branches'),
    'pt': ('Videira', 'Jesus é isto, e nós somos os ramos'),
  }),
  ScrambleEntry('MAT 8:8', {
    'es': ('Centurión', 'Militar romano con gran fe'),
    'en': ('Centurion', 'Roman officer with great faith'),
    'pt': ('Centurião', 'Militar romano de grande fé'),
  }),
  ScrambleEntry('MAT 9:9', {
    'es': ('Mateo', 'Cobraba impuestos y siguió a Jesús'),
    'en': ('Matthew', 'Left his tax booth to follow Jesus'),
    'pt': ('Mateus', 'Cobrava impostos e seguiu Jesus'),
  }),
  ScrambleEntry('MAT 10:3', {
    'es': ('Bartolomé', 'Uno de los doce apóstoles'),
    'en': ('Bartholomew', 'One of the twelve apostles'),
    'pt': ('Bartolomeu', 'Um dos doze apóstolos'),
  }),
  ScrambleEntry('MAT 13:31', {
    'es': ('Mostaza', 'Semilla muy pequeña que crece mucho'),
    'en': ('Mustard', 'Tiny seed that grows large'),
    'pt': ('Mostarda', 'Semente pequenina que cresce muito'),
  }),
  ScrambleEntry('MAT 13:33', {
    'es': ('Levadura', 'Hace crecer toda la masa'),
    'en': ('Yeast', 'Makes all the dough rise'),
    'pt': ('Fermento', 'Faz crescer toda a massa'),
  }),
  ScrambleEntry('MAT 13:46', {
    'es': ('Perla', 'Un mercader vendió todo por ella'),
    'en': ('Pearl', 'A merchant sold everything for it'),
    'pt': ('Pérola', 'Um negociante vendeu tudo por ela'),
  }),
  ScrambleEntry('MAT 14:29', {
    'es': ('Pedro', 'Caminó sobre el agua hacia Jesús'),
    'en': ('Peter', 'Walked on the water toward Jesus'),
    'pt': ('Pedro', 'Andou sobre as águas até Jesus'),
  }),
  ScrambleEntry('MAT 17:2', {
    'es': ('Transfiguración', 'El rostro de Jesús brilló como el sol'),
    'en': ('Transfiguration', "Jesus' face shone like the sun"),
    'pt': ('Transfiguração', 'O rosto de Jesus brilhou como o sol'),
  }),
  ScrambleEntry('MAT 26:15', {
    'es': ('Judas', 'Entregó a Jesús por treinta monedas'),
    'en': ('Judas', 'Betrayed Jesus for thirty coins'),
    'pt': ('Judas', 'Entregou Jesus por trinta moedas'),
  }),
  ScrambleEntry('MAT 26:36', {
    'es': ('Getsemaní', 'Jesús oró allí antes de su arresto'),
    'en': ('Gethsemane', 'Jesus prayed there before his arrest'),
    'pt': ('Getsêmani', 'Jesus orou ali antes de ser preso'),
  }),
  ScrambleEntry('MAT 26:57', {
    'es': ('Caifás', 'Sumo sacerdote que interrogó a Jesús'),
    'en': ('Caiaphas', 'High priest who questioned Jesus'),
    'pt': ('Caifás', 'Sumo sacerdote que interrogou Jesus'),
  }),
  ScrambleEntry('MAT 27:21', {
    'es': ('Barrabás', 'Preso que la gente pidió soltar'),
    'en': ('Barabbas', 'Prisoner the crowd asked to free'),
    'pt': ('Barrabás', 'Preso que o povo pediu para soltar'),
  }),
  ScrambleEntry('MAT 27:24', {
    'es': ('Pilato', 'Se lavó las manos'),
    'en': ('Pilate', 'Washed his hands'),
    'pt': ('Pilatos', 'Lavou as mãos'),
  }),
  ScrambleEntry('MAT 27:33', {
    'es': ('Gólgota', 'Lugar de la Calavera'),
    'en': ('Golgotha', 'Place of the Skull'),
    'pt': ('Gólgota', 'Lugar da Caveira'),
  }),
  ScrambleEntry('MAT 27:57', {
    'es': ('Arimatea', 'Pueblo del José que enterró a Jesús'),
    'en': ('Arimathea', 'Town of the Joseph who buried Jesus'),
    'pt': ('Arimateia', 'Cidade do José que sepultou Jesus'),
  }),
  ScrambleEntry('MRK 2:1', {
    'es': ('Capernaúm', 'Allí bajaron a un paralítico por el techo'),
    'en': ('Capernaum', 'Where a paralyzed man came through the roof'),
    'pt': ('Cafarnaum', 'Ali desceram um paralítico pelo telhado'),
  }),
  ScrambleEntry('MRK 5:22', {
    'es': ('Jairo', 'Rogó por su hija enferma'),
    'en': ('Jairus', 'Begged for his sick daughter'),
    'pt': ('Jairo', 'Rogou por sua filha doente'),
  }),
  ScrambleEntry('MRK 10:46', {
    'es': ('Bartimeo', 'Ciego sentado junto al camino'),
    'en': ('Bartimaeus', 'Blind man sitting by the road'),
    'pt': ('Bartimeu', 'Cego sentado à beira do caminho'),
  }),
  ScrambleEntry('MRK 15:24', {
    'es': ('Crucifixión', 'Así murió Jesús'),
    'en': ('Crucifixion', 'How Jesus died'),
    'pt': ('Crucificação', 'Assim morreu Jesus'),
  }),
  ScrambleEntry('LUK 1:20', {
    'es': ('Zacarías', 'Quedó mudo hasta nacer su hijo'),
    'en': ('Zechariah', 'Was mute until his son was born'),
    'pt': ('Zacarias', 'Ficou mudo até o filho nascer'),
  }),
  ScrambleEntry('LUK 1:26', {
    'es': ('Gabriel', 'Ángel enviado a Nazaret'),
    'en': ('Gabriel', 'Angel sent to Nazareth'),
    'pt': ('Gabriel', 'Anjo enviado a Nazaré'),
  }),
  ScrambleEntry('LUK 1:31', {
    'es': ('María', 'Madre de Jesús'),
    'en': ('Mary', 'Mother of Jesus'),
    'pt': ('Maria', 'Mãe de Jesus'),
  }),
  ScrambleEntry('LUK 1:57', {
    'es': ('Elisabet', 'Madre de Juan el Bautista'),
    'en': ('Elizabeth', 'Mother of John the Baptist'),
    'pt': ('Isabel', 'Mãe de João Batista'),
  }),
  ScrambleEntry('LUK 2:7', {
    'es': ('Pesebre', 'Primera cuna de Jesús'),
    'en': ('Manger', "Jesus' first bed"),
    'pt': ('Manjedoura', 'Primeiro berço de Jesus'),
  }),
  ScrambleEntry('LUK 2:10', {
    'es': ('Ángel', 'Dio buenas noticias a los pastores'),
    'en': ('Angel', 'Gave good news to the shepherds'),
    'pt': ('Anjo', 'Deu boas notícias aos pastores'),
  }),
  ScrambleEntry('LUK 2:28', {
    'es': ('Simeón', 'Tomó al niño Jesús en sus brazos'),
    'en': ('Simeon', 'Took baby Jesus in his arms'),
    'pt': ('Simeão', 'Tomou o menino Jesus nos braços'),
  }),
  ScrambleEntry('LUK 3:8', {
    'es': ('Arrepentimiento', 'Cambio de corazón que da frutos'),
    'en': ('Repentance', 'Change of heart that bears fruit'),
    'pt': ('Arrependimento', 'Mudança de coração que dá frutos'),
  }),
  ScrambleEntry('LUK 4:16', {
    'es': ('Nazaret', 'Pueblo donde se crió Jesús'),
    'en': ('Nazareth', 'Town where Jesus grew up'),
    'pt': ('Nazaré', 'Cidade onde Jesus cresceu'),
  }),
  ScrambleEntry('LUK 10:33', {
    'es': ('Samaritano', 'Ayudó al herido del camino'),
    'en': ('Samaritan', 'Helped the wounded man on the road'),
    'pt': ('Samaritano', 'Ajudou o ferido no caminho'),
  }),
  ScrambleEntry('LUK 10:40', {
    'es': ('Marta', 'Estaba ocupada con muchos quehaceres'),
    'en': ('Martha', 'Was busy with many chores'),
    'pt': ('Marta', 'Estava ocupada com muitos afazeres'),
  }),
  ScrambleEntry('LUK 14:27', {
    'es': ('Discípulo', 'Toma su cruz y sigue a Jesús'),
    'en': ('Disciple', 'Takes up the cross and follows Jesus'),
    'pt': ('Discípulo', 'Toma a sua cruz e segue Jesus'),
  }),
  ScrambleEntry('LUK 18:11', {
    'es': ('Fariseo', 'Oraba dando gracias por no ser como otros'),
    'en': ('Pharisee', 'Thanked God he was not like others'),
    'pt': ('Fariseu', 'Orava grato por não ser como os outros'),
  }),
  ScrambleEntry('LUK 19:4', {
    'es': ('Zaqueo', 'Subió a un árbol para ver a Jesús'),
    'en': ('Zacchaeus', 'Climbed a tree to see Jesus'),
    'pt': ('Zaqueu', 'Subiu em uma árvore para ver Jesus'),
  }),
  ScrambleEntry('LUK 19:41', {
    'es': ('Jerusalén', 'Ciudad por la que lloró Jesús'),
    'en': ('Jerusalem', 'City Jesus wept over'),
    'pt': ('Jerusalém', 'Cidade pela qual Jesus chorou'),
  }),
  ScrambleEntry('LUK 24:13', {
    'es': ('Emaús', 'Dos discípulos iban hacia allá'),
    'en': ('Emmaus', 'Two disciples were walking there'),
    'pt': ('Emaús', 'Dois discípulos iam para lá'),
  }),
  ScrambleEntry('JHN 1:29', {
    'es': ('Cordero', 'Quita el pecado del mundo'),
    'en': ('Lamb', 'Takes away the sin of the world'),
    'pt': ('Cordeiro', 'Tira o pecado do mundo'),
  }),
  ScrambleEntry('JHN 1:40', {
    'es': ('Andrés', 'Hermano de Simón Pedro'),
    'en': ('Andrew', "Simon Peter's brother"),
    'pt': ('André', 'Irmão de Simão Pedro'),
  }),
  ScrambleEntry('JHN 3:2', {
    'es': ('Nicodemo', 'Visitó a Jesús de noche'),
    'en': ('Nicodemus', 'Visited Jesus at night'),
    'pt': ('Nicodemos', 'Visitou Jesus à noite'),
  }),
  ScrambleEntry('JHN 4:7', {
    'es': ('Samaria', 'Región de la mujer del pozo'),
    'en': ('Samaria', 'Region of the woman at the well'),
    'pt': ('Samaria', 'Região da mulher do poço'),
  }),
  ScrambleEntry('JHN 11:1', {
    'es': ('Betania', 'Aldea de Lázaro, María y Marta'),
    'en': ('Bethany', 'Village of Lazarus, Mary and Martha'),
    'pt': ('Betânia', 'Aldeia de Lázaro, Maria e Marta'),
  }),
  ScrambleEntry('JHN 11:25', {
    'es': ('Resurrección', 'Jesús dijo que él lo es, y la vida'),
    'en': ('Resurrection', 'Jesus said he is this, and the life'),
    'pt': ('Ressurreição', 'Jesus disse que é isto, e a vida'),
  }),
  ScrambleEntry('JHN 11:43', {
    'es': ('Lázaro', 'Salió vivo de su tumba'),
    'en': ('Lazarus', 'Came out of his tomb alive'),
    'pt': ('Lázaro', 'Saiu vivo do túmulo'),
  }),
  ScrambleEntry('JHN 14:26', {
    'es': ('Consolador', 'Otro nombre del Espíritu Santo'),
    'en': ('Comforter', 'Another name for the Holy Spirit'),
    'pt': ('Consolador', 'Outro nome do Espírito Santo'),
  }),
  ScrambleEntry('JHN 18:10', {
    'es': ('Malco', 'Pedro le cortó la oreja'),
    'en': ('Malchus', 'Peter cut off his ear'),
    'pt': ('Malco', 'Pedro cortou a orelha dele'),
  }),
  ScrambleEntry('JHN 19:17', {
    'es': ('Cruz', 'Jesús la cargó hasta el Calvario'),
    'en': ('Cross', 'Jesus carried it to Calvary'),
    'pt': ('Cruz', 'Jesus a carregou até o Calvário'),
  }),
  ScrambleEntry('JHN 20:27', {
    'es': ('Tomás', 'Quiso ver y tocar para creer'),
    'en': ('Thomas', 'Wanted to see and touch to believe'),
    'pt': ('Tomé', 'Quis ver e tocar para crer'),
  }),
  ScrambleEntry('ACT 2:1', {
    'es': ('Pentecostés', 'Día en que vino el Espíritu Santo'),
    'en': ('Pentecost', 'Day the Holy Spirit came'),
    'pt': ('Pentecostes', 'Dia em que veio o Espírito Santo'),
  }),
  ScrambleEntry('ACT 4:36', {
    'es': ('Bernabé', 'Su nombre significa: hijo de consolación'),
    'en': ('Barnabas', 'His name means: son of encouragement'),
    'pt': ('Barnabé', 'Seu nome significa: filho da consolação'),
  }),
  ScrambleEntry('ACT 7:2', {
    'es': ('Mesopotamia', 'Allí vivía Abraham cuando Dios lo llamó'),
    'en': ('Mesopotamia', 'Abraham lived there when God called him'),
    'pt': ('Mesopotâmia', 'Ali vivia Abraão quando Deus o chamou'),
  }),
  ScrambleEntry('ACT 7:59', {
    'es': ('Esteban', 'Oraba mientras lo apedreaban'),
    'en': ('Stephen', 'Prayed while being stoned'),
    'pt': ('Estêvão', 'Orava enquanto o apedrejavam'),
  }),
  ScrambleEntry('ACT 8:35', {
    'es': ('Felipe', 'Le explicó las Escrituras a un etíope'),
    'en': ('Philip', 'Explained Scripture to an Ethiopian'),
    'pt': ('Filipe', 'Explicou as Escrituras a um etíope'),
  }),
  ScrambleEntry('ACT 9:3', {
    'es': ('Damasco', 'Saulo iba hacia esa ciudad'),
    'en': ('Damascus', 'Saul was on his way to that city'),
    'pt': ('Damasco', 'Saulo ia para essa cidade'),
  }),
  ScrambleEntry('ACT 9:36', {
    'es': ('Dorcas', 'Hacía ropa y ayudaba a los pobres'),
    'en': ('Dorcas', 'Made clothes and helped the poor'),
    'pt': ('Dorcas', 'Fazia roupas e ajudava os pobres'),
  }),
  ScrambleEntry('ACT 10:1', {
    'es': ('Cornelio', 'Centurión de Cesarea que oraba siempre'),
    'en': ('Cornelius', 'Praying centurion from Caesarea'),
    'pt': ('Cornélio', 'Centurião de Cesareia que sempre orava'),
  }),
  ScrambleEntry('ACT 13:9', {
    'es': ('Pablo', 'Antes se llamaba Saulo'),
    'en': ('Paul', 'Was also called Saul'),
    'pt': ('Paulo', 'Também se chamava Saulo'),
  }),
  ScrambleEntry('ACT 16:14', {
    'es': ('Lidia', 'Vendía telas de púrpura'),
    'en': ('Lydia', 'Sold purple cloth'),
    'pt': ('Lídia', 'Vendia tecidos de púrpura'),
  }),
  ScrambleEntry('ACT 16:25', {
    'es': ('Silas', 'Cantó con Pablo en la cárcel'),
    'en': ('Silas', 'Sang with Paul in prison'),
    'pt': ('Silas', 'Cantou com Paulo na prisão'),
  }),
  ScrambleEntry('ACT 18:3', {
    'es': ('Priscila', 'Hacía tiendas con Aquila'),
    'en': ('Priscilla', 'Made tents with Aquila'),
    'pt': ('Priscila', 'Fazia tendas com Áquila'),
  }),
  ScrambleEntry('ACT 19:28', {
    'es': ('Éfeso', 'Ciudad de la diosa Diana'),
    'en': ('Ephesus', 'City of the goddess Artemis'),
    'pt': ('Éfeso', 'Cidade da deusa Diana'),
  }),
  ScrambleEntry('ACT 20:9', {
    'es': ('Eutico', 'Se durmió y cayó por la ventana'),
    'en': ('Eutychus', 'Fell asleep and out of the window'),
    'pt': ('Êutico', 'Dormiu e caiu da janela'),
  }),
  ScrambleEntry('ACT 21:8', {
    'es': ('Evangelista', 'Anuncia las buenas nuevas'),
    'en': ('Evangelist', 'Announces the good news'),
    'pt': ('Evangelista', 'Anuncia as boas novas'),
  }),
  ScrambleEntry('ROM 4:25', {
    'es': ('Justificación', 'Ser declarado justo ante Dios'),
    'en': ('Justification', 'Being declared right before God'),
    'pt': ('Justificação', 'Ser declarado justo diante de Deus'),
  }),
  ScrambleEntry('ROM 12:12', {
    'es': ('Tribulación', 'Hay que ser pacientes en ella'),
    'en': ('Tribulation', 'Be patient in it'),
    'pt': ('Tribulação', 'É preciso ser paciente nela'),
  }),
  ScrambleEntry('1CO 13:4', {
    'es': ('Corintios', 'Carta que dice: el amor es paciente'),
    'en': ('Corinthians', 'Letter that says love is patient'),
    'pt': ('Coríntios', 'Carta que diz: o amor é paciente'),
  }),
  ScrambleEntry('1CO 15:52', {
    'es': ('Trompeta', 'La última anunciará la resurrección'),
    'en': ('Trumpet', 'The last one will raise the dead'),
    'pt': ('Trombeta', 'A última anunciará a ressurreição'),
  }),
  ScrambleEntry('2CO 5:18', {
    'es': ('Reconciliación', 'Volver a estar en paz con Dios'),
    'en': ('Reconciliation', 'Being at peace with God again'),
    'pt': ('Reconciliação', 'Voltar a estar em paz com Deus'),
  }),
  ScrambleEntry('GAL 5:23', {
    'es': ('Mansedumbre', 'Fruto del Espíritu, junto a la templanza'),
    'en': ('Gentleness', 'Fruit of the Spirit, next to self-control'),
    'pt': ('Mansidão', 'Fruto do Espírito, junto ao domínio próprio'),
  }),
  ScrambleEntry('EPH 2:8', {
    'es': ('Gracia', 'Por ella somos salvos'),
    'en': ('Grace', 'By it we are saved'),
    'pt': ('Graça', 'Por ela somos salvos'),
  }),
  ScrambleEntry('PHP 4:13', {
    'es': ('Filipenses', 'Carta que dice: todo lo puedo en Cristo'),
    'en': ('Philippians', 'Letter that says: I can do all this in Christ'),
    'pt': ('Filipenses', 'Carta que diz: tudo posso em Cristo'),
  }),
  ScrambleEntry('1TH 4:3', {
    'es': ('Santificación', 'La voluntad de Dios: ser apartados para él'),
    'en': ('Sanctification', "God's will: being set apart for him"),
    'pt': ('Santificação', 'A vontade de Deus: ser separados para ele'),
  }),
  ScrambleEntry('1TH 4:16', {
    'es': ('Arcángel', 'Su voz sonará cuando vuelva el Señor'),
    'en': ('Archangel', 'His voice will sound when the Lord returns'),
    'pt': ('Arcanjo', 'Sua voz soará quando o Senhor voltar'),
  }),
  ScrambleEntry('1TH 5:17', {
    'es': ('Tesalonicenses', 'Carta que dice: oren sin cesar'),
    'en': ('Thessalonians', 'Letter that says: pray without ceasing'),
    'pt': ('Tessalonicenses', 'Carta que diz: orem sem cessar'),
  }),
  ScrambleEntry('2TI 1:5', {
    'es': ('Timoteo', 'Nieto de Loida e hijo de Eunice'),
    'en': ('Timothy', 'Grandson of Lois and son of Eunice'),
    'pt': ('Timóteo', 'Neto de Loide e filho de Eunice'),
  }),
  ScrambleEntry('HEB 5:1', {
    'es': ('Sacerdote', 'Ofrecía sacrificios por el pueblo'),
    'en': ('Priest', 'Offered sacrifices for the people'),
    'pt': ('Sacerdote', 'Oferecia sacrifícios pelo povo'),
  }),
  ScrambleEntry('HEB 12:1', {
    'es': ('Perseverancia', 'Con ella corremos la carrera'),
    'en': ('Perseverance', 'With it we run the race'),
    'pt': ('Perseverança', 'Com ela corremos a corrida'),
  }),
  ScrambleEntry('JAS 1:5', {
    'es': ('Sabiduría', 'Pídela a Dios si te falta'),
    'en': ('Wisdom', 'Ask God for it if you lack it'),
    'pt': ('Sabedoria', 'Peça a Deus se lhe faltar'),
  }),
  ScrambleEntry('REV 1:1', {
    'es': ('Apocalipsis', 'Último libro de la Biblia'),
    'en': ('Revelation', 'Last book of the Bible'),
    'pt': ('Apocalipse', 'Último livro da Bíblia'),
  }),
  ScrambleEntry('REV 1:9', {
    'es': ('Patmos', 'Isla donde Juan tuvo visiones'),
    'en': ('Patmos', 'Island where John saw visions'),
    'pt': ('Patmos', 'Ilha onde João teve visões'),
  }),
  ScrambleEntry('REV 3:8', {
    'es': ('Filadelfia', 'Iglesia con una puerta abierta'),
    'en': ('Philadelphia', 'Church with an open door'),
    'pt': ('Filadélfia', 'Igreja com uma porta aberta'),
  }),
  ScrambleEntry('REV 3:16', {
    'es': ('Laodicea', 'Iglesia tibia, ni fría ni caliente'),
    'en': ('Laodicea', 'Lukewarm church, neither hot nor cold'),
    'pt': ('Laodiceia', 'Igreja morna, nem fria nem quente'),
  }),
  ScrambleEntry('REV 16:16', {
    'es': ('Armagedón', 'Lugar de la batalla final'),
    'en': ('Armageddon', 'Place of the final battle'),
    'pt': ('Armagedom', 'Lugar da batalha final'),
  }),
  ScrambleEntry('REV 22:21', {
    'es': ('Amén', 'Última palabra de la Biblia'),
    'en': ('Amen', 'Last word of the Bible'),
    'pt': ('Amém', 'Última palavra da Bíblia'),
  }),
];

/// Nombres de los libros de la Biblia.
const bookNames = {
  'GEN': {'es': 'Génesis', 'en': 'Genesis', 'pt': 'Gênesis'},
  'EXO': {'es': 'Éxodo', 'en': 'Exodus', 'pt': 'Êxodo'},
  'NUM': {'es': 'Números', 'en': 'Numbers', 'pt': 'Números'},
  'DEU': {'es': 'Deuteronomio', 'en': 'Deuteronomy', 'pt': 'Deuteronômio'},
  'JOS': {'es': 'Josué', 'en': 'Joshua', 'pt': 'Josué'},
  'JDG': {'es': 'Jueces', 'en': 'Judges', 'pt': 'Juízes'},
  'RUT': {'es': 'Rut', 'en': 'Ruth', 'pt': 'Rute'},
  '1SA': {'es': '1 Samuel', 'en': '1 Samuel', 'pt': '1 Samuel'},
  '2SA': {'es': '2 Samuel', 'en': '2 Samuel', 'pt': '2 Samuel'},
  '1KI': {'es': '1 Reyes', 'en': '1 Kings', 'pt': '1 Reis'},
  '2KI': {'es': '2 Reyes', 'en': '2 Kings', 'pt': '2 Reis'},
  'EZR': {'es': 'Esdras', 'en': 'Ezra', 'pt': 'Esdras'},
  'NEH': {'es': 'Nehemías', 'en': 'Nehemiah', 'pt': 'Neemias'},
  'EST': {'es': 'Ester', 'en': 'Esther', 'pt': 'Ester'},
  'PSA': {'es': 'Salmos', 'en': 'Psalms', 'pt': 'Salmos'},
  'ECC': {'es': 'Eclesiastés', 'en': 'Ecclesiastes', 'pt': 'Eclesiastes'},
  'ISA': {'es': 'Isaías', 'en': 'Isaiah', 'pt': 'Isaías'},
  'JER': {'es': 'Jeremías', 'en': 'Jeremiah', 'pt': 'Jeremias'},
  'LAM': {'es': 'Lamentaciones', 'en': 'Lamentations', 'pt': 'Lamentações'},
  'EZK': {'es': 'Ezequiel', 'en': 'Ezekiel', 'pt': 'Ezequiel'},
  'DAN': {'es': 'Daniel', 'en': 'Daniel', 'pt': 'Daniel'},
  'JOL': {'es': 'Joel', 'en': 'Joel', 'pt': 'Joel'},
  'AMO': {'es': 'Amós', 'en': 'Amos', 'pt': 'Amós'},
  'JON': {'es': 'Jonás', 'en': 'Jonah', 'pt': 'Jonas'},
  'MIC': {'es': 'Miqueas', 'en': 'Micah', 'pt': 'Miqueias'},
  'MAT': {'es': 'Mateo', 'en': 'Matthew', 'pt': 'Mateus'},
  'MRK': {'es': 'Marcos', 'en': 'Mark', 'pt': 'Marcos'},
  'LUK': {'es': 'Lucas', 'en': 'Luke', 'pt': 'Lucas'},
  'JHN': {'es': 'Juan', 'en': 'John', 'pt': 'João'},
  'ACT': {'es': 'Hechos', 'en': 'Acts', 'pt': 'Atos'},
  'ROM': {'es': 'Romanos', 'en': 'Romans', 'pt': 'Romanos'},
  '1CO': {'es': '1 Corintios', 'en': '1 Corinthians', 'pt': '1 Coríntios'},
  '2CO': {'es': '2 Corintios', 'en': '2 Corinthians', 'pt': '2 Coríntios'},
  'GAL': {'es': 'Gálatas', 'en': 'Galatians', 'pt': 'Gálatas'},
  'EPH': {'es': 'Efesios', 'en': 'Ephesians', 'pt': 'Efésios'},
  'PHP': {'es': 'Filipenses', 'en': 'Philippians', 'pt': 'Filipenses'},
  '1TH': {
    'es': '1 Tesalonicenses',
    'en': '1 Thessalonians',
    'pt': '1 Tessalonicenses',
  },
  '2TI': {'es': '2 Timoteo', 'en': '2 Timothy', 'pt': '2 Timóteo'},
  'HEB': {'es': 'Hebreos', 'en': 'Hebrews', 'pt': 'Hebreus'},
  'JAS': {'es': 'Santiago', 'en': 'James', 'pt': 'Tiago'},
  'REV': {'es': 'Apocalipsis', 'en': 'Revelation', 'pt': 'Apocalipse'},
};
