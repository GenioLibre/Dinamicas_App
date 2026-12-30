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
  String get keepPlaying => 'Seguir jugando';

  @override
  String get winLine => '¡Línea!';

  @override
  String get winDiagonal => '¡Diagonal!';

  @override
  String get winFull => '🎉 BINGO 🎉';

  @override
  String get winRowMessage => 'Completaste una fila.';

  @override
  String get winColumnMessage => 'Completaste una columna.';

  @override
  String get winDiagonalMessage => 'Completaste una diagonal.';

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
  String charadesRules(int rounds) {
    return 'Uno actúa sin hablar y su equipo adivina. Son $rounds rondas.';
  }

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
  String unscrambleRules(int lives) {
    return 'Ordena las letras y levanta tu torre, un piso por palabra. Puedes pasar $lives veces. Si se acaba el tiempo, termina el juego.';
  }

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
  String get impostorRules =>
      'Todos ven la palabra secreta, menos el impostor. En cada ronda dan una pista y eliminan a alguien. Si el impostor llega al final, gana.';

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
  String get talkTime => 'Tiempo para discutir';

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
}
