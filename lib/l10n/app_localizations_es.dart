// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Dinámicas Cristianas';

  @override
  String get homeTitle => 'Dinámicas\nCristianas';

  @override
  String get language => 'Idioma';

  @override
  String get chooseGame => 'Elige un juego';

  @override
  String get bingoTitle => 'Bingo Cristiano';

  @override
  String get bingoDescription =>
      'Canta las cartas bíblicas y completa tu tablero.';

  @override
  String get charadesTitle => 'Charada';

  @override
  String get charadesDescription =>
      'Actúa sin hablar para que tu equipo adivine.';

  @override
  String get printablesTitle => 'Imprimibles';

  @override
  String get printablesDescription => 'Tableros y cartas para jugar en papel.';

  @override
  String get howToPlay => '¿Cómo vas a jugar?';

  @override
  String get player => 'Jugador';

  @override
  String get playerDescription => 'Marca en tu tablero las cartas que oigas.';

  @override
  String get moderator => 'Moderador';

  @override
  String get moderatorDescription =>
      'Saca las cartas y mira las que ya salieron.';

  @override
  String cardCount(int number, int total) {
    return 'Carta $number de $total';
  }

  @override
  String get nextCard => 'Siguiente carta';

  @override
  String get historyEmpty => 'Aquí verás las cartas que ya salieron';

  @override
  String get history => 'Ya salieron';

  @override
  String get gameOver => '¡Fin del juego!';

  @override
  String get allCardsDrawn => 'Ya salieron todas las cartas.';

  @override
  String get newGame => 'Nuevo juego';

  @override
  String get newGameQuestion => '¿Nuevo juego?';

  @override
  String get startOver => 'Empezar de cero';

  @override
  String get cancel => 'Cancelar';

  @override
  String get eraseHistory =>
      'Se borrará el historial de cartas de esta partida.';

  @override
  String get eraseMarks => 'Se borrarán tus marcas y recibirás otro tablero.';

  @override
  String get myBoard => 'Mi tablero';

  @override
  String markedCount(int number, int total) {
    return '$number de $total marcadas';
  }

  @override
  String get winFull => '🎉 BINGO 🎉';

  @override
  String get winFullMessage => '¡Completaste todo el tablero!';

  @override
  String get paperA4 => 'Papel A4';

  @override
  String get paperLetter => 'Papel carta';

  @override
  String get boards => 'Tableros';

  @override
  String boardsDescription(int count) {
    return '$count cartas por hoja. Cada tablero sale diferente.';
  }

  @override
  String get allCards => 'Todas las cartas';

  @override
  String allCardsDescription(int cards, int sheets) {
    return 'Las $cards cartas para recortar y cantar. Son $sheets hojas.';
  }

  @override
  String get print => 'Imprimir';

  @override
  String get sharePdf => 'Compartir PDF';

  @override
  String get pdfError => 'No se pudo crear el PDF. Prueba con menos tableros.';

  @override
  String boardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tableros',
      one: '1 tablero',
    );
    return '$_temp0';
  }

  @override
  String get fewerBoards => 'Menos tableros';

  @override
  String get moreBoards => 'Más tableros';

  @override
  String boardNumber(int number) {
    return 'Tablero $number';
  }

  @override
  String get boardsFile => 'tableros-bingo-cristiano';

  @override
  String get cardsFile => 'cartas-bingo-cristiano';

  @override
  String get teams => 'Equipos';

  @override
  String get turnTime => 'Tiempo por turno';

  @override
  String get difficulty => 'Dificultad';

  @override
  String get easy => 'Fácil';

  @override
  String get hard => 'Difícil';

  @override
  String get all => 'Todo';

  @override
  String get categories => 'Categorías';

  @override
  String get chooseCategory => 'Elige una categoría';

  @override
  String get start => 'Empezar';

  @override
  String get teamRed => 'Equipo Rojo';

  @override
  String get teamBlue => 'Equipo Azul';

  @override
  String get teamYellow => 'Equipo Amarillo';

  @override
  String get teamGreen => 'Equipo Verde';

  @override
  String round(int number, int total) {
    return 'Ronda $number de $total';
  }

  @override
  String get startTurn => 'Empezar turno';

  @override
  String get passPhone =>
      'Pasa el teléfono a quien va a actuar.\nLos demás, sin mirar.';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Seguir';

  @override
  String seconds(int count) {
    return '$count segundos';
  }

  @override
  String get skip => 'Pasar';

  @override
  String get limitPasses => 'Limitar los pases';

  @override
  String get passesPerTurn => 'Pases por turno';

  @override
  String get fewer => 'Menos';

  @override
  String get more => 'Más';

  @override
  String get guessed => 'Adivinaron';

  @override
  String points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos',
      one: '1 punto',
    );
    return '$_temp0';
  }

  @override
  String get fixWords => 'Confirma las palabras que adivinaron.';

  @override
  String get seeResult => 'Ver resultado';

  @override
  String get nextTeam => 'Siguiente equipo';

  @override
  String get result => 'Resultado';

  @override
  String get tie => '¡Empate!';

  @override
  String winner(String team) {
    return '¡Gana el\n$team!';
  }

  @override
  String get playAgain => 'Jugar otra vez';

  @override
  String get leaveQuestion => '¿Salir?';

  @override
  String get leaveMessage => 'Se perderán los puntos de esta partida.';

  @override
  String get leave => 'Salir';

  @override
  String get unscrambleTitle => 'Descífralo';

  @override
  String get unscrambleDescription =>
      'Ordena las letras antes de que acabe el tiempo.';

  @override
  String get medium => 'Medio';

  @override
  String get expert => 'Experto';

  @override
  String letterRange(int min, int max) {
    return 'De $min a $max letras';
  }

  @override
  String letterMinimum(int min) {
    return '$min letras o más';
  }

  @override
  String record(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Récord: $count pisos',
      one: 'Récord: 1 piso',
      zero: 'Sin récord todavía',
    );
    return '$_temp0';
  }

  @override
  String floors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pisos',
      one: '1 piso',
    );
    return '$_temp0';
  }

  @override
  String get tapLetters => 'Toca las letras en orden';

  @override
  String get almost => 'Casi. Toca una letra para quitarla.';

  @override
  String get shuffle => 'Mezclar';

  @override
  String get hint => 'Pista';

  @override
  String get letter => 'Letra';

  @override
  String get timeUp => '¡Se acabó el tiempo!';

  @override
  String get wellDone => '¡Muy bien!';

  @override
  String get theWordWas => 'La palabra era';

  @override
  String get nextWord => 'Siguiente palabra';

  @override
  String get seeTower => 'Ver mi torre';

  @override
  String get yourTower => 'Tu torre';

  @override
  String get newRecord => '¡Nuevo récord!';

  @override
  String get emptyTower => 'Esta vez no hubo pisos. ¡Prueba otra vez!';

  @override
  String get wordTime => 'Tiempo por palabra';

  @override
  String get leaveTower =>
      'Se terminará esta partida. Tu récord queda guardado.';

  @override
  String get chooseLevel => 'Elige un nivel';

  @override
  String get giveUp => 'No la sé';

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan $count vidas',
      one: 'queda 1 vida',
      zero: 'no quedan vidas',
    );
    return '$_temp0';
  }

  @override
  String get showCategory => 'Mostrar categoría';

  @override
  String get showCategoryDetail => 'Dice si es un nombre, un lugar, un verbo…';

  @override
  String categoryIs(String name) {
    return 'Categoría: $name';
  }

  @override
  String get categoryName => 'Nombre';

  @override
  String get categoryPlace => 'Lugar';

  @override
  String get categoryPeople => 'Personaje o grupo';

  @override
  String get categoryBook => 'Libro de la Biblia';

  @override
  String get categoryThing => 'Objeto';

  @override
  String get categoryFood => 'Comida';

  @override
  String get categoryNature => 'Naturaleza';

  @override
  String get categoryFeeling => 'Sentimiento o virtud';

  @override
  String get categoryVerb => 'Verbo';

  @override
  String get categoryEvent => 'Suceso';

  @override
  String get categoryBelief => 'Enseñanza';

  @override
  String get endMatch => 'Fin de la partida';

  @override
  String get endMatchQuestion => '¿Terminar la partida?';

  @override
  String get endMatchMessage => 'Verán el resumen y quién ganó.';

  @override
  String get endMatchUneven =>
      'Ojo: no todos los equipos han jugado los mismos turnos.';

  @override
  String get endMatchAction => 'Terminar';

  @override
  String get categoryAnimal => 'Animal';

  @override
  String get categoryParable => 'Parábola';

  @override
  String categoryCount(int count, int total) {
    return '$count de $total marcadas';
  }

  @override
  String get selectAll => 'Marcar todas';

  @override
  String get selectNone => 'Quitar todas';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palabras',
      one: '1 palabra',
    );
    return '$_temp0';
  }

  @override
  String get needCategories => 'Marca más categorías para este nivel';

  @override
  String get soundOn => 'Activar sonido';

  @override
  String get soundOff => 'Silenciar';

  @override
  String get impostorTitle => 'El Impostor';

  @override
  String get impostorDescription => 'Uno finge saber la palabra. ¡Descúbranlo!';

  @override
  String get players => 'Jugadores';

  @override
  String playerNumber(int number) {
    return 'Jugador $number';
  }

  @override
  String get addPlayer => 'Agregar jugador';

  @override
  String get removePlayer => 'Quitar jugador';

  @override
  String get impostors => 'Impostores';

  @override
  String twoNeeds(int count) {
    return 'Para 2 impostores hacen falta $count jugadores.';
  }

  @override
  String get impostorHint => 'El impostor ve la categoría';

  @override
  String get impostorHintDetail => 'Más fácil para él. Bueno para empezar.';

  @override
  String get passTo => 'Pásale el teléfono a';

  @override
  String get onlyYou => 'Que nadie más mire.';

  @override
  String get seeSecret => 'Ver mi palabra';

  @override
  String get yourWord => 'La palabra secreta es';

  @override
  String get youAreImpostor => 'Eres el impostor';

  @override
  String get pretend => 'Finge que sabes la palabra.';

  @override
  String yourPartner(String name) {
    return 'El otro impostor es $name';
  }

  @override
  String get hideSecret => 'Ya la vi, esconder';

  @override
  String roundNumber(int number) {
    return 'Ronda $number';
  }

  @override
  String get giveClues =>
      'Cada uno dice una sola palabra como pista, en este orden:';

  @override
  String get startTalk => 'Ya dieron sus pistas';

  @override
  String get whoIsIt => '¿Quién es el impostor?';

  @override
  String get talkNow => 'Hablen y decidan por quién votar.';

  @override
  String get voteNow => 'Votar';

  @override
  String get voteTitle => '¿A quién eliminan?';

  @override
  String get voteHelp => 'Señalen todos a la vez. Toca al más votado.';

  @override
  String voteOut(String name) {
    return 'Eliminar a $name';
  }

  @override
  String get choosePlayer => 'Toca un jugador';

  @override
  String get nobodyOut => 'Empate: nadie sale';

  @override
  String get wasInnocent => 'No era el impostor';

  @override
  String get wasImpostor => '¡Era el impostor!';

  @override
  String playersLeft(int count) {
    return 'Quedan $count jugadores';
  }

  @override
  String get nextRound => 'Siguiente ronda';

  @override
  String get seeWinner => 'Ver quién ganó';

  @override
  String get lastChance => 'Última oportunidad';

  @override
  String lastChanceHelp(String name) {
    return '$name, di la palabra secreta en voz alta. Si aciertas, ganas.';
  }

  @override
  String get guessRight => 'Acertó';

  @override
  String get guessWrong => 'No acertó';

  @override
  String get groupWins => '¡Gana el grupo!';

  @override
  String impostorWins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Ganan los impostores!',
      one: '¡Gana el impostor!',
    );
    return '$_temp0';
  }

  @override
  String impostorWas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los impostores eran',
      one: 'El impostor era',
    );
    return '$_temp0';
  }

  @override
  String get leaveImpostor => 'Se terminará esta partida.';

  @override
  String get instructions => 'Cómo se juega';

  @override
  String get whoWins => 'Quién gana';

  @override
  String get understood => 'Entendido';

  @override
  String get bingoSteps =>
      'Uno es el moderador. Los demás son jugadores, cada uno con su teléfono o un tablero impreso.\nEl moderador saca las cartas y dice su nombre en voz alta.\nSi tienes la carta en tu tablero, tócala para marcarla.\nCuando completes una línea, grita: ¡Bingo!';

  @override
  String get bingoGoal =>
      'Antes de empezar, elijan cómo se gana: una fila o columna, una diagonal o el tablero lleno.';

  @override
  String get bingoTip =>
      'Para comprobar a un ganador, el moderador toca «Terminar juego» y ve todas las cartas que salieron.';

  @override
  String get charadesSteps =>
      'Formen los equipos. En cada turno juega un equipo, y uno de sus integrantes actúa.\nSolo quien actúa ve la palabra. No puede hablar ni hacer sonidos.\nSi su equipo adivina, toca «Adivinaron». Si es muy difícil, toca «Pasar». Pueden limitar los pases por turno.\nAl acabar el tiempo, confirmen las palabras y pasen el teléfono al otro equipo.';

  @override
  String charadesGoal(int rounds) {
    return 'Cada palabra adivinada es un punto. Tras $rounds rondas, gana el equipo con más puntos.';
  }

  @override
  String get charadesTip =>
      '¿Poco tiempo? Con «Fin de la partida» ven el resumen antes de terminar las rondas.';

  @override
  String unscrambleSteps(int lives) {
    return 'Elige las categorías, el tiempo y un nivel.\nToca las letras en orden para formar la palabra. Si te equivocas, toca una letra para quitarla.\nCada acierto suma un piso a tu torre.\nSi no sabes la palabra, toca «No la sé». Solo puedes pasar $lives veces.';
  }

  @override
  String get unscrambleGoal =>
      'Haz la torre más alta y supera tu récord. Si se acaba el tiempo, termina el juego.';

  @override
  String unscrambleTip(int helps) {
    return '«Pista» explica la palabra y «Letra» pone una en su lugar. Tienes $helps ayudas por partida.';
  }

  @override
  String get impostorSteps =>
      'Pasen el teléfono. Todos ven la misma palabra secreta, menos el impostor.\nPor turnos, cada uno dice una sola palabra como pista. El impostor finge.\nDiscutan un minuto y voten. El más votado queda eliminado y la app revela quién era.\nSi no era el impostor, siguen con otra ronda y la misma palabra.';

  @override
  String get impostorGoal =>
      'El grupo, si elimina al impostor. El impostor, si llega al final o si adivina la palabra al ser descubierto.';

  @override
  String get impostorTip =>
      'Den pistas ni muy claras ni muy raras. Los eliminados no hablan.';

  @override
  String get endGame => 'Terminar juego';

  @override
  String get keepPlaying => 'Seguir jugando';

  @override
  String get review => 'Revisar';

  @override
  String get backToBoard => 'Volver al tablero';

  @override
  String drawnCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salieron $count cartas',
      one: 'Salió 1 carta',
    );
    return '$_temp0';
  }

  @override
  String get drawnCardsHelp =>
      'Busca aquí las cartas del ganador y toca las que encuentres. Si falta una, no salió.';

  @override
  String get reviewHelp =>
      'Dile estas cartas al moderador y toca las que sí salieron.';

  @override
  String get privacyTitle => 'Privacidad';

  @override
  String get adChoices => 'Cambiar permisos de anuncios';

  @override
  String get privacyText =>
      'No pedimos registro ni creamos cuentas. No recogemos tu nombre, correo ni contactos.\nLos nombres de los jugadores, los récords y las partidas se guardan solo en tu teléfono. Se borran al desinstalar la app, o si borras sus datos.\nLa app muestra anuncios de Google AdMob. Para mostrarlos y evitar fraudes, Google puede recibir datos como la dirección IP, identificadores del dispositivo, el tipo de teléfono, la ubicación aproximada y si tocaste un anuncio.\nPedimos anuncios no personalizados y aptos para todo público. En algunos países te preguntaremos antes de mostrarlos.\nGoogle explica cómo usa esos datos en policies.google.com/technologies/partner-sites.\nLa app no está dirigida a menores de 13 años.\nPara preguntas o pedidos sobre privacidad: github.com/GenioLibre/Dinamicas_App/issues.';

  @override
  String get hiddenTitle => 'Carta Oculta';

  @override
  String get hiddenDescription =>
      'Reconoce la carta antes de que se abran los cuadros.';

  @override
  String get hiddenEasy =>
      'Los cuadros se abren uno a uno. Eligen entre 4 nombres.';

  @override
  String get hiddenMedium =>
      'Detrás de los cuadros, la imagen viene borrosa, ampliada, en negativo o de cabeza. Responden en voz alta.';

  @override
  String get hiddenHard =>
      'Efectos más fuertes, remolinos y la mitad de las cartas de cabeza. Responden en voz alta.';

  @override
  String hiddenSteps(int seconds) {
    return 'Formen los equipos. Cada uno tiene un botón de su color.\nLa carta sale tapada y sus cuadros se abren uno a uno. En Medio y Difícil, la imagen de atrás también viene alterada.\nSi tu equipo la reconoce, toca su botón. Tienen $seconds segundos para responder.\nEn Fácil eligen entre 4 nombres. En los otros niveles lo dicen en voz alta y luego miran la carta.';
  }

  @override
  String hiddenGoal(int cards) {
    return 'Cuantos menos cuadros abiertos, más puntos: de 5 a 1. Tras $cards cartas, gana el equipo con más puntos.';
  }

  @override
  String get hiddenTip =>
      'Si fallan en Fácil, quedan fuera de esa carta y los demás siguen. En los otros niveles, cada rival gana 1 punto.';

  @override
  String get seeCard => 'Ver la carta';

  @override
  String get sayName => 'Digan el nombre en voz alta y luego miren la carta.';

  @override
  String teamGuessed(String team) {
    return '¿Acertó el $team?';
  }

  @override
  String get nobodyKnows => 'Nadie la sabe';

  @override
  String get nobodyScored => 'Nadie acertó';

  @override
  String get rivalsScore => 'No acertó: 1 punto para cada rival';

  @override
  String get favorites => 'Favoritos';

  @override
  String get moreGames => 'Más juegos';

  @override
  String get addFavorite => 'Agregar a favoritos';

  @override
  String get removeFavorite => 'Quitar de favoritos';

  @override
  String get memoryTitle => 'Memoria';

  @override
  String get memoryDescription => 'Voltea las cartas y encuentra las parejas.';

  @override
  String get memoryPlayers => 'Jugadores o equipos';

  @override
  String get memoryPairs => 'Parejas';

  @override
  String memoryTurn(String team) {
    return 'Turno del $team';
  }

  @override
  String memoryMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count intentos',
      one: '1 intento',
    );
    return '$_temp0';
  }

  @override
  String memoryBest(String moves) {
    return 'Récord: $moves';
  }

  @override
  String get memorySteps =>
      'Elige cuántos juegan y cuántas parejas hay.\nEn tu turno, voltea dos cartas.\nSi son iguales, ganas la pareja y juegas otra vez.\nSi son distintas, se esconden y le toca al siguiente.';

  @override
  String get memoryGoal =>
      'Quien encuentre más parejas. Si juegas a solas, trata de usar menos intentos que en tu récord.';

  @override
  String get memoryTip => 'Fíjate también en las cartas que voltean los demás.';
}
