import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'),
    Locale('en'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Dinámicas Cristianas'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In es, this message translates to:
  /// **'Dinámicas\nCristianas'**
  String get homeTitle;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @chooseGame.
  ///
  /// In es, this message translates to:
  /// **'Elige un juego'**
  String get chooseGame;

  /// No description provided for @bingoTitle.
  ///
  /// In es, this message translates to:
  /// **'Bingo Cristiano'**
  String get bingoTitle;

  /// No description provided for @bingoDescription.
  ///
  /// In es, this message translates to:
  /// **'Canta las cartas bíblicas y completa tu tablero.'**
  String get bingoDescription;

  /// No description provided for @charadesTitle.
  ///
  /// In es, this message translates to:
  /// **'Charada'**
  String get charadesTitle;

  /// No description provided for @charadesDescription.
  ///
  /// In es, this message translates to:
  /// **'Actúa sin hablar para que tu equipo adivine.'**
  String get charadesDescription;

  /// No description provided for @printablesTitle.
  ///
  /// In es, this message translates to:
  /// **'Imprimibles'**
  String get printablesTitle;

  /// No description provided for @printablesDescription.
  ///
  /// In es, this message translates to:
  /// **'Tableros y cartas para jugar en papel.'**
  String get printablesDescription;

  /// No description provided for @howToPlay.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo vas a jugar?'**
  String get howToPlay;

  /// No description provided for @player.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get player;

  /// No description provided for @playerDescription.
  ///
  /// In es, this message translates to:
  /// **'Marca en tu tablero las cartas que oigas.'**
  String get playerDescription;

  /// No description provided for @moderator.
  ///
  /// In es, this message translates to:
  /// **'Moderador'**
  String get moderator;

  /// No description provided for @moderatorDescription.
  ///
  /// In es, this message translates to:
  /// **'Saca las cartas y mira las que ya salieron.'**
  String get moderatorDescription;

  /// No description provided for @cardCount.
  ///
  /// In es, this message translates to:
  /// **'Carta {number} de {total}'**
  String cardCount(int number, int total);

  /// No description provided for @nextCard.
  ///
  /// In es, this message translates to:
  /// **'Siguiente carta'**
  String get nextCard;

  /// No description provided for @historyEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás las cartas que ya salieron'**
  String get historyEmpty;

  /// No description provided for @history.
  ///
  /// In es, this message translates to:
  /// **'Ya salieron'**
  String get history;

  /// No description provided for @gameOver.
  ///
  /// In es, this message translates to:
  /// **'¡Fin del juego!'**
  String get gameOver;

  /// No description provided for @allCardsDrawn.
  ///
  /// In es, this message translates to:
  /// **'Ya salieron todas las cartas.'**
  String get allCardsDrawn;

  /// No description provided for @newGame.
  ///
  /// In es, this message translates to:
  /// **'Nuevo juego'**
  String get newGame;

  /// No description provided for @newGameQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Nuevo juego?'**
  String get newGameQuestion;

  /// No description provided for @startOver.
  ///
  /// In es, this message translates to:
  /// **'Empezar de cero'**
  String get startOver;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @eraseHistory.
  ///
  /// In es, this message translates to:
  /// **'Se borrará el historial de cartas de esta partida.'**
  String get eraseHistory;

  /// No description provided for @eraseMarks.
  ///
  /// In es, this message translates to:
  /// **'Se borrarán tus marcas y recibirás otro tablero.'**
  String get eraseMarks;

  /// No description provided for @myBoard.
  ///
  /// In es, this message translates to:
  /// **'Mi tablero'**
  String get myBoard;

  /// No description provided for @markedCount.
  ///
  /// In es, this message translates to:
  /// **'{number} de {total} marcadas'**
  String markedCount(int number, int total);

  /// No description provided for @winFull.
  ///
  /// In es, this message translates to:
  /// **'🎉 BINGO 🎉'**
  String get winFull;

  /// No description provided for @winFullMessage.
  ///
  /// In es, this message translates to:
  /// **'¡Completaste todo el tablero!'**
  String get winFullMessage;

  /// No description provided for @paperA4.
  ///
  /// In es, this message translates to:
  /// **'Papel A4'**
  String get paperA4;

  /// No description provided for @paperLetter.
  ///
  /// In es, this message translates to:
  /// **'Papel carta'**
  String get paperLetter;

  /// No description provided for @boards.
  ///
  /// In es, this message translates to:
  /// **'Tableros'**
  String get boards;

  /// No description provided for @boardsDescription.
  ///
  /// In es, this message translates to:
  /// **'{count} cartas por hoja. Cada tablero sale diferente.'**
  String boardsDescription(int count);

  /// No description provided for @allCards.
  ///
  /// In es, this message translates to:
  /// **'Todas las cartas'**
  String get allCards;

  /// No description provided for @allCardsDescription.
  ///
  /// In es, this message translates to:
  /// **'Las {cards} cartas para recortar y cantar. Son {sheets} hojas.'**
  String allCardsDescription(int cards, int sheets);

  /// No description provided for @print.
  ///
  /// In es, this message translates to:
  /// **'Imprimir'**
  String get print;

  /// No description provided for @sharePdf.
  ///
  /// In es, this message translates to:
  /// **'Compartir PDF'**
  String get sharePdf;

  /// No description provided for @pdfError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear el PDF. Prueba con menos tableros.'**
  String get pdfError;

  /// No description provided for @boardCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 tablero} other{{count} tableros}}'**
  String boardCount(int count);

  /// No description provided for @fewerBoards.
  ///
  /// In es, this message translates to:
  /// **'Menos tableros'**
  String get fewerBoards;

  /// No description provided for @moreBoards.
  ///
  /// In es, this message translates to:
  /// **'Más tableros'**
  String get moreBoards;

  /// No description provided for @boardNumber.
  ///
  /// In es, this message translates to:
  /// **'Tablero {number}'**
  String boardNumber(int number);

  /// No description provided for @boardsFile.
  ///
  /// In es, this message translates to:
  /// **'tableros-bingo-cristiano'**
  String get boardsFile;

  /// No description provided for @cardsFile.
  ///
  /// In es, this message translates to:
  /// **'cartas-bingo-cristiano'**
  String get cardsFile;

  /// No description provided for @teams.
  ///
  /// In es, this message translates to:
  /// **'Equipos'**
  String get teams;

  /// No description provided for @turnTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo por turno'**
  String get turnTime;

  /// No description provided for @difficulty.
  ///
  /// In es, this message translates to:
  /// **'Dificultad'**
  String get difficulty;

  /// No description provided for @easy.
  ///
  /// In es, this message translates to:
  /// **'Fácil'**
  String get easy;

  /// No description provided for @hard.
  ///
  /// In es, this message translates to:
  /// **'Difícil'**
  String get hard;

  /// No description provided for @all.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get all;

  /// No description provided for @categories.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get categories;

  /// No description provided for @chooseCategory.
  ///
  /// In es, this message translates to:
  /// **'Elige una categoría'**
  String get chooseCategory;

  /// No description provided for @start.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get start;

  /// No description provided for @teamRed.
  ///
  /// In es, this message translates to:
  /// **'Equipo Rojo'**
  String get teamRed;

  /// No description provided for @teamBlue.
  ///
  /// In es, this message translates to:
  /// **'Equipo Azul'**
  String get teamBlue;

  /// No description provided for @teamYellow.
  ///
  /// In es, this message translates to:
  /// **'Equipo Amarillo'**
  String get teamYellow;

  /// No description provided for @teamGreen.
  ///
  /// In es, this message translates to:
  /// **'Equipo Verde'**
  String get teamGreen;

  /// No description provided for @round.
  ///
  /// In es, this message translates to:
  /// **'Ronda {number} de {total}'**
  String round(int number, int total);

  /// No description provided for @startTurn.
  ///
  /// In es, this message translates to:
  /// **'Empezar turno'**
  String get startTurn;

  /// No description provided for @passPhone.
  ///
  /// In es, this message translates to:
  /// **'Pasa el teléfono a quien va a actuar.\nLos demás, sin mirar.'**
  String get passPhone;

  /// No description provided for @pause.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In es, this message translates to:
  /// **'Seguir'**
  String get resume;

  /// No description provided for @seconds.
  ///
  /// In es, this message translates to:
  /// **'{count} segundos'**
  String seconds(int count);

  /// No description provided for @skip.
  ///
  /// In es, this message translates to:
  /// **'Pasar'**
  String get skip;

  /// No description provided for @limitPasses.
  ///
  /// In es, this message translates to:
  /// **'Limitar los pases'**
  String get limitPasses;

  /// No description provided for @passesPerTurn.
  ///
  /// In es, this message translates to:
  /// **'Pases por turno'**
  String get passesPerTurn;

  /// No description provided for @fewer.
  ///
  /// In es, this message translates to:
  /// **'Menos'**
  String get fewer;

  /// No description provided for @more.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get more;

  /// No description provided for @guessed.
  ///
  /// In es, this message translates to:
  /// **'Adivinaron'**
  String get guessed;

  /// No description provided for @points.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 punto} other{{count} puntos}}'**
  String points(int count);

  /// No description provided for @fixWords.
  ///
  /// In es, this message translates to:
  /// **'Confirma las palabras que adivinaron.'**
  String get fixWords;

  /// No description provided for @seeResult.
  ///
  /// In es, this message translates to:
  /// **'Ver resultado'**
  String get seeResult;

  /// No description provided for @nextTeam.
  ///
  /// In es, this message translates to:
  /// **'Siguiente equipo'**
  String get nextTeam;

  /// No description provided for @result.
  ///
  /// In es, this message translates to:
  /// **'Resultado'**
  String get result;

  /// No description provided for @tie.
  ///
  /// In es, this message translates to:
  /// **'¡Empate!'**
  String get tie;

  /// No description provided for @winner.
  ///
  /// In es, this message translates to:
  /// **'¡Gana el\n{team}!'**
  String winner(String team);

  /// No description provided for @playAgain.
  ///
  /// In es, this message translates to:
  /// **'Jugar otra vez'**
  String get playAgain;

  /// No description provided for @leaveQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Salir?'**
  String get leaveQuestion;

  /// No description provided for @leaveMessage.
  ///
  /// In es, this message translates to:
  /// **'Se perderán los puntos de esta partida.'**
  String get leaveMessage;

  /// No description provided for @leave.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get leave;

  /// No description provided for @unscrambleTitle.
  ///
  /// In es, this message translates to:
  /// **'Descífralo'**
  String get unscrambleTitle;

  /// No description provided for @unscrambleDescription.
  ///
  /// In es, this message translates to:
  /// **'Ordena las letras antes de que acabe el tiempo.'**
  String get unscrambleDescription;

  /// No description provided for @medium.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get medium;

  /// No description provided for @expert.
  ///
  /// In es, this message translates to:
  /// **'Experto'**
  String get expert;

  /// No description provided for @letterRange.
  ///
  /// In es, this message translates to:
  /// **'De {min} a {max} letras'**
  String letterRange(int min, int max);

  /// No description provided for @letterMinimum.
  ///
  /// In es, this message translates to:
  /// **'{min} letras o más'**
  String letterMinimum(int min);

  /// No description provided for @record.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin récord todavía} =1{Récord: 1 piso} other{Récord: {count} pisos}}'**
  String record(int count);

  /// No description provided for @floors.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 piso} other{{count} pisos}}'**
  String floors(int count);

  /// No description provided for @tapLetters.
  ///
  /// In es, this message translates to:
  /// **'Toca las letras en orden'**
  String get tapLetters;

  /// No description provided for @almost.
  ///
  /// In es, this message translates to:
  /// **'Casi. Toca una letra para quitarla.'**
  String get almost;

  /// No description provided for @shuffle.
  ///
  /// In es, this message translates to:
  /// **'Mezclar'**
  String get shuffle;

  /// No description provided for @hint.
  ///
  /// In es, this message translates to:
  /// **'Pista'**
  String get hint;

  /// No description provided for @letter.
  ///
  /// In es, this message translates to:
  /// **'Letra'**
  String get letter;

  /// No description provided for @timeUp.
  ///
  /// In es, this message translates to:
  /// **'¡Se acabó el tiempo!'**
  String get timeUp;

  /// No description provided for @wellDone.
  ///
  /// In es, this message translates to:
  /// **'¡Muy bien!'**
  String get wellDone;

  /// No description provided for @theWordWas.
  ///
  /// In es, this message translates to:
  /// **'La palabra era'**
  String get theWordWas;

  /// No description provided for @nextWord.
  ///
  /// In es, this message translates to:
  /// **'Siguiente palabra'**
  String get nextWord;

  /// No description provided for @seeTower.
  ///
  /// In es, this message translates to:
  /// **'Ver mi torre'**
  String get seeTower;

  /// No description provided for @yourTower.
  ///
  /// In es, this message translates to:
  /// **'Tu torre'**
  String get yourTower;

  /// No description provided for @newRecord.
  ///
  /// In es, this message translates to:
  /// **'¡Nuevo récord!'**
  String get newRecord;

  /// No description provided for @emptyTower.
  ///
  /// In es, this message translates to:
  /// **'Esta vez no hubo pisos. ¡Prueba otra vez!'**
  String get emptyTower;

  /// No description provided for @wordTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo por palabra'**
  String get wordTime;

  /// No description provided for @leaveTower.
  ///
  /// In es, this message translates to:
  /// **'Se terminará esta partida. Tu récord queda guardado.'**
  String get leaveTower;

  /// No description provided for @chooseLevel.
  ///
  /// In es, this message translates to:
  /// **'Elige un nivel'**
  String get chooseLevel;

  /// No description provided for @giveUp.
  ///
  /// In es, this message translates to:
  /// **'No la sé'**
  String get giveUp;

  /// No description provided for @livesLeft.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{no quedan vidas} =1{queda 1 vida} other{quedan {count} vidas}}'**
  String livesLeft(int count);

  /// No description provided for @showCategory.
  ///
  /// In es, this message translates to:
  /// **'Mostrar categoría'**
  String get showCategory;

  /// No description provided for @showCategoryDetail.
  ///
  /// In es, this message translates to:
  /// **'Dice si es un nombre, un lugar, un verbo…'**
  String get showCategoryDetail;

  /// No description provided for @categoryIs.
  ///
  /// In es, this message translates to:
  /// **'Categoría: {name}'**
  String categoryIs(String name);

  /// No description provided for @categoryName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get categoryName;

  /// No description provided for @categoryPlace.
  ///
  /// In es, this message translates to:
  /// **'Lugar'**
  String get categoryPlace;

  /// No description provided for @categoryPeople.
  ///
  /// In es, this message translates to:
  /// **'Personaje o grupo'**
  String get categoryPeople;

  /// No description provided for @categoryBook.
  ///
  /// In es, this message translates to:
  /// **'Libro de la Biblia'**
  String get categoryBook;

  /// No description provided for @categoryThing.
  ///
  /// In es, this message translates to:
  /// **'Objeto'**
  String get categoryThing;

  /// No description provided for @categoryFood.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get categoryFood;

  /// No description provided for @categoryNature.
  ///
  /// In es, this message translates to:
  /// **'Naturaleza'**
  String get categoryNature;

  /// No description provided for @categoryFeeling.
  ///
  /// In es, this message translates to:
  /// **'Sentimiento o virtud'**
  String get categoryFeeling;

  /// No description provided for @categoryVerb.
  ///
  /// In es, this message translates to:
  /// **'Verbo'**
  String get categoryVerb;

  /// No description provided for @categoryEvent.
  ///
  /// In es, this message translates to:
  /// **'Suceso'**
  String get categoryEvent;

  /// No description provided for @categoryBelief.
  ///
  /// In es, this message translates to:
  /// **'Enseñanza'**
  String get categoryBelief;

  /// No description provided for @endMatch.
  ///
  /// In es, this message translates to:
  /// **'Fin de la partida'**
  String get endMatch;

  /// No description provided for @endMatchQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Terminar la partida?'**
  String get endMatchQuestion;

  /// No description provided for @endMatchMessage.
  ///
  /// In es, this message translates to:
  /// **'Verán el resumen y quién ganó.'**
  String get endMatchMessage;

  /// No description provided for @endMatchUneven.
  ///
  /// In es, this message translates to:
  /// **'Ojo: no todos los equipos han jugado los mismos turnos.'**
  String get endMatchUneven;

  /// No description provided for @endMatchAction.
  ///
  /// In es, this message translates to:
  /// **'Terminar'**
  String get endMatchAction;

  /// No description provided for @categoryAnimal.
  ///
  /// In es, this message translates to:
  /// **'Animal'**
  String get categoryAnimal;

  /// No description provided for @categoryParable.
  ///
  /// In es, this message translates to:
  /// **'Parábola'**
  String get categoryParable;

  /// No description provided for @categoryCount.
  ///
  /// In es, this message translates to:
  /// **'{count} de {total} marcadas'**
  String categoryCount(int count, int total);

  /// No description provided for @selectAll.
  ///
  /// In es, this message translates to:
  /// **'Marcar todas'**
  String get selectAll;

  /// No description provided for @selectNone.
  ///
  /// In es, this message translates to:
  /// **'Quitar todas'**
  String get selectNone;

  /// No description provided for @wordCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 palabra} other{{count} palabras}}'**
  String wordCount(int count);

  /// No description provided for @needCategories.
  ///
  /// In es, this message translates to:
  /// **'Marca más categorías para este nivel'**
  String get needCategories;

  /// No description provided for @soundOn.
  ///
  /// In es, this message translates to:
  /// **'Activar sonido'**
  String get soundOn;

  /// No description provided for @soundOff.
  ///
  /// In es, this message translates to:
  /// **'Silenciar'**
  String get soundOff;

  /// No description provided for @impostorTitle.
  ///
  /// In es, this message translates to:
  /// **'El Impostor'**
  String get impostorTitle;

  /// No description provided for @impostorDescription.
  ///
  /// In es, this message translates to:
  /// **'Uno finge saber la palabra. ¡Descúbranlo!'**
  String get impostorDescription;

  /// No description provided for @players.
  ///
  /// In es, this message translates to:
  /// **'Jugadores'**
  String get players;

  /// No description provided for @playerNumber.
  ///
  /// In es, this message translates to:
  /// **'Jugador {number}'**
  String playerNumber(int number);

  /// No description provided for @addPlayer.
  ///
  /// In es, this message translates to:
  /// **'Agregar jugador'**
  String get addPlayer;

  /// No description provided for @removePlayer.
  ///
  /// In es, this message translates to:
  /// **'Quitar jugador'**
  String get removePlayer;

  /// No description provided for @impostors.
  ///
  /// In es, this message translates to:
  /// **'Impostores'**
  String get impostors;

  /// No description provided for @twoNeeds.
  ///
  /// In es, this message translates to:
  /// **'Para 2 impostores hacen falta {count} jugadores.'**
  String twoNeeds(int count);

  /// No description provided for @impostorHint.
  ///
  /// In es, this message translates to:
  /// **'El impostor ve la categoría'**
  String get impostorHint;

  /// No description provided for @impostorHintDetail.
  ///
  /// In es, this message translates to:
  /// **'Más fácil para él. Bueno para empezar.'**
  String get impostorHintDetail;

  /// No description provided for @passTo.
  ///
  /// In es, this message translates to:
  /// **'Pásale el teléfono a'**
  String get passTo;

  /// No description provided for @onlyYou.
  ///
  /// In es, this message translates to:
  /// **'Que nadie más mire.'**
  String get onlyYou;

  /// No description provided for @seeSecret.
  ///
  /// In es, this message translates to:
  /// **'Ver mi palabra'**
  String get seeSecret;

  /// No description provided for @yourWord.
  ///
  /// In es, this message translates to:
  /// **'La palabra secreta es'**
  String get yourWord;

  /// No description provided for @youAreImpostor.
  ///
  /// In es, this message translates to:
  /// **'Eres el impostor'**
  String get youAreImpostor;

  /// No description provided for @pretend.
  ///
  /// In es, this message translates to:
  /// **'Finge que sabes la palabra.'**
  String get pretend;

  /// No description provided for @yourPartner.
  ///
  /// In es, this message translates to:
  /// **'El otro impostor es {name}'**
  String yourPartner(String name);

  /// No description provided for @hideSecret.
  ///
  /// In es, this message translates to:
  /// **'Ya la vi, esconder'**
  String get hideSecret;

  /// No description provided for @roundNumber.
  ///
  /// In es, this message translates to:
  /// **'Ronda {number}'**
  String roundNumber(int number);

  /// No description provided for @giveClues.
  ///
  /// In es, this message translates to:
  /// **'Cada uno dice una sola palabra como pista, en este orden:'**
  String get giveClues;

  /// No description provided for @startTalk.
  ///
  /// In es, this message translates to:
  /// **'Ya dieron sus pistas'**
  String get startTalk;

  /// No description provided for @whoIsIt.
  ///
  /// In es, this message translates to:
  /// **'¿Quién es el impostor?'**
  String get whoIsIt;

  /// No description provided for @talkNow.
  ///
  /// In es, this message translates to:
  /// **'Hablen y decidan por quién votar.'**
  String get talkNow;

  /// No description provided for @voteNow.
  ///
  /// In es, this message translates to:
  /// **'Votar'**
  String get voteNow;

  /// No description provided for @voteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿A quién eliminan?'**
  String get voteTitle;

  /// No description provided for @voteHelp.
  ///
  /// In es, this message translates to:
  /// **'Señalen todos a la vez. Toca al más votado.'**
  String get voteHelp;

  /// No description provided for @voteOut.
  ///
  /// In es, this message translates to:
  /// **'Eliminar a {name}'**
  String voteOut(String name);

  /// No description provided for @choosePlayer.
  ///
  /// In es, this message translates to:
  /// **'Toca un jugador'**
  String get choosePlayer;

  /// No description provided for @nobodyOut.
  ///
  /// In es, this message translates to:
  /// **'Empate: nadie sale'**
  String get nobodyOut;

  /// No description provided for @wasInnocent.
  ///
  /// In es, this message translates to:
  /// **'No era el impostor'**
  String get wasInnocent;

  /// No description provided for @wasImpostor.
  ///
  /// In es, this message translates to:
  /// **'¡Era el impostor!'**
  String get wasImpostor;

  /// No description provided for @playersLeft.
  ///
  /// In es, this message translates to:
  /// **'Quedan {count} jugadores'**
  String playersLeft(int count);

  /// No description provided for @nextRound.
  ///
  /// In es, this message translates to:
  /// **'Siguiente ronda'**
  String get nextRound;

  /// No description provided for @seeWinner.
  ///
  /// In es, this message translates to:
  /// **'Ver quién ganó'**
  String get seeWinner;

  /// No description provided for @lastChance.
  ///
  /// In es, this message translates to:
  /// **'Última oportunidad'**
  String get lastChance;

  /// No description provided for @lastChanceHelp.
  ///
  /// In es, this message translates to:
  /// **'{name}, di la palabra secreta en voz alta. Si aciertas, ganas.'**
  String lastChanceHelp(String name);

  /// No description provided for @guessRight.
  ///
  /// In es, this message translates to:
  /// **'Acertó'**
  String get guessRight;

  /// No description provided for @guessWrong.
  ///
  /// In es, this message translates to:
  /// **'No acertó'**
  String get guessWrong;

  /// No description provided for @groupWins.
  ///
  /// In es, this message translates to:
  /// **'¡Gana el grupo!'**
  String get groupWins;

  /// No description provided for @impostorWins.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{¡Gana el impostor!} other{¡Ganan los impostores!}}'**
  String impostorWins(int count);

  /// No description provided for @impostorWas.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{El impostor era} other{Los impostores eran}}'**
  String impostorWas(int count);

  /// No description provided for @leaveImpostor.
  ///
  /// In es, this message translates to:
  /// **'Se terminará esta partida.'**
  String get leaveImpostor;

  /// No description provided for @instructions.
  ///
  /// In es, this message translates to:
  /// **'Cómo se juega'**
  String get instructions;

  /// No description provided for @whoWins.
  ///
  /// In es, this message translates to:
  /// **'Quién gana'**
  String get whoWins;

  /// No description provided for @understood.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get understood;

  /// No description provided for @bingoSteps.
  ///
  /// In es, this message translates to:
  /// **'Uno es el moderador. Los demás son jugadores, cada uno con su teléfono o un tablero impreso.\nEl moderador saca las cartas y dice su nombre en voz alta.\nSi tienes la carta en tu tablero, tócala para marcarla.\nCuando completes una línea, grita: ¡Bingo!'**
  String get bingoSteps;

  /// No description provided for @bingoGoal.
  ///
  /// In es, this message translates to:
  /// **'Antes de empezar, elijan cómo se gana: una fila o columna, una diagonal o el tablero lleno.'**
  String get bingoGoal;

  /// No description provided for @bingoTip.
  ///
  /// In es, this message translates to:
  /// **'Para comprobar a un ganador, el moderador toca «Terminar juego» y ve todas las cartas que salieron.'**
  String get bingoTip;

  /// No description provided for @charadesSteps.
  ///
  /// In es, this message translates to:
  /// **'Formen los equipos. En cada turno juega un equipo, y uno de sus integrantes actúa.\nSolo quien actúa ve la palabra. No puede hablar ni hacer sonidos.\nSi su equipo adivina, toca «Adivinaron». Si es muy difícil, toca «Pasar». Pueden limitar los pases por turno.\nAl acabar el tiempo, confirmen las palabras y pasen el teléfono al otro equipo.'**
  String get charadesSteps;

  /// No description provided for @charadesGoal.
  ///
  /// In es, this message translates to:
  /// **'Cada palabra adivinada es un punto. Tras {rounds} rondas, gana el equipo con más puntos.'**
  String charadesGoal(int rounds);

  /// No description provided for @charadesTip.
  ///
  /// In es, this message translates to:
  /// **'¿Poco tiempo? Con «Fin de la partida» ven el resumen antes de terminar las rondas.'**
  String get charadesTip;

  /// No description provided for @unscrambleSteps.
  ///
  /// In es, this message translates to:
  /// **'Elige las categorías, el tiempo y un nivel.\nToca las letras en orden para formar la palabra. Si te equivocas, toca una letra para quitarla.\nCada acierto suma un piso a tu torre.\nSi no sabes la palabra, toca «No la sé». Solo puedes pasar {lives} veces.'**
  String unscrambleSteps(int lives);

  /// No description provided for @unscrambleGoal.
  ///
  /// In es, this message translates to:
  /// **'Haz la torre más alta y supera tu récord. Si se acaba el tiempo, termina el juego.'**
  String get unscrambleGoal;

  /// No description provided for @unscrambleTip.
  ///
  /// In es, this message translates to:
  /// **'«Pista» explica la palabra y «Letra» pone una en su lugar. Tienes {helps} ayudas por partida.'**
  String unscrambleTip(int helps);

  /// No description provided for @impostorSteps.
  ///
  /// In es, this message translates to:
  /// **'Pasen el teléfono. Todos ven la misma palabra secreta, menos el impostor.\nPor turnos, cada uno dice una sola palabra como pista. El impostor finge.\nDiscutan un minuto y voten. El más votado queda eliminado y la app revela quién era.\nSi no era el impostor, siguen con otra ronda y la misma palabra.'**
  String get impostorSteps;

  /// No description provided for @impostorGoal.
  ///
  /// In es, this message translates to:
  /// **'El grupo, si elimina al impostor. El impostor, si llega al final o si adivina la palabra al ser descubierto.'**
  String get impostorGoal;

  /// No description provided for @impostorTip.
  ///
  /// In es, this message translates to:
  /// **'Den pistas ni muy claras ni muy raras. Los eliminados no hablan.'**
  String get impostorTip;

  /// No description provided for @endGame.
  ///
  /// In es, this message translates to:
  /// **'Terminar juego'**
  String get endGame;

  /// No description provided for @keepPlaying.
  ///
  /// In es, this message translates to:
  /// **'Seguir jugando'**
  String get keepPlaying;

  /// No description provided for @review.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get review;

  /// No description provided for @backToBoard.
  ///
  /// In es, this message translates to:
  /// **'Volver al tablero'**
  String get backToBoard;

  /// No description provided for @drawnCards.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Salió 1 carta} other{Salieron {count} cartas}}'**
  String drawnCards(int count);

  /// No description provided for @drawnCardsHelp.
  ///
  /// In es, this message translates to:
  /// **'Busca aquí las cartas del ganador y toca las que encuentres. Si falta una, no salió.'**
  String get drawnCardsHelp;

  /// No description provided for @reviewHelp.
  ///
  /// In es, this message translates to:
  /// **'Dile estas cartas al moderador y toca las que sí salieron.'**
  String get reviewHelp;

  /// No description provided for @privacyTitle.
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get privacyTitle;

  /// No description provided for @adChoices.
  ///
  /// In es, this message translates to:
  /// **'Cambiar permisos de anuncios'**
  String get adChoices;

  /// No description provided for @privacyText.
  ///
  /// In es, this message translates to:
  /// **'No pedimos registro ni creamos cuentas. No recogemos tu nombre, correo ni contactos.\nLos nombres de los jugadores, los récords y las partidas se guardan solo en tu teléfono. Se borran al desinstalar la app, o si borras sus datos.\nLa app muestra anuncios de Google AdMob. Para mostrarlos y evitar fraudes, Google puede recibir datos como la dirección IP, identificadores del dispositivo, el tipo de teléfono, la ubicación aproximada y si tocaste un anuncio.\nPedimos anuncios no personalizados y aptos para todo público. En algunos países te preguntaremos antes de mostrarlos.\nGoogle explica cómo usa esos datos en policies.google.com/technologies/partner-sites.\nLa app no está dirigida a menores de 13 años.\nPara preguntas o pedidos sobre privacidad: github.com/GenioLibre/Dinamicas_App/issues.'**
  String get privacyText;

  /// No description provided for @hiddenTitle.
  ///
  /// In es, this message translates to:
  /// **'Carta Oculta'**
  String get hiddenTitle;

  /// No description provided for @hiddenDescription.
  ///
  /// In es, this message translates to:
  /// **'Reconoce la carta antes de que se abran los cuadros.'**
  String get hiddenDescription;

  /// No description provided for @hiddenEasy.
  ///
  /// In es, this message translates to:
  /// **'Los cuadros se abren uno a uno. Eligen entre 4 nombres.'**
  String get hiddenEasy;

  /// No description provided for @hiddenMedium.
  ///
  /// In es, this message translates to:
  /// **'Detrás de los cuadros, la imagen viene borrosa, ampliada, en negativo o de cabeza. Responden en voz alta.'**
  String get hiddenMedium;

  /// No description provided for @hiddenHard.
  ///
  /// In es, this message translates to:
  /// **'Efectos más fuertes, remolinos y la mitad de las cartas de cabeza. Responden en voz alta.'**
  String get hiddenHard;

  /// No description provided for @hiddenSteps.
  ///
  /// In es, this message translates to:
  /// **'Formen los equipos. Cada uno tiene un botón de su color.\nLa carta sale tapada y sus cuadros se abren uno a uno. En Medio y Difícil, la imagen de atrás también viene alterada.\nSi tu equipo la reconoce, toca su botón. Tienen {seconds} segundos para responder.\nEn Fácil eligen entre 4 nombres. En los otros niveles lo dicen en voz alta y luego miran la carta.'**
  String hiddenSteps(int seconds);

  /// No description provided for @hiddenGoal.
  ///
  /// In es, this message translates to:
  /// **'Cuantos menos cuadros abiertos, más puntos: de 5 a 1. Tras {cards} cartas, gana el equipo con más puntos.'**
  String hiddenGoal(int cards);

  /// No description provided for @hiddenTip.
  ///
  /// In es, this message translates to:
  /// **'Si fallan en Fácil, quedan fuera de esa carta y los demás siguen. En los otros niveles, cada rival gana 1 punto.'**
  String get hiddenTip;

  /// No description provided for @seeCard.
  ///
  /// In es, this message translates to:
  /// **'Ver la carta'**
  String get seeCard;

  /// No description provided for @sayName.
  ///
  /// In es, this message translates to:
  /// **'Digan el nombre en voz alta y luego miren la carta.'**
  String get sayName;

  /// No description provided for @teamGuessed.
  ///
  /// In es, this message translates to:
  /// **'¿Acertó el {team}?'**
  String teamGuessed(String team);

  /// No description provided for @nobodyKnows.
  ///
  /// In es, this message translates to:
  /// **'Nadie la sabe'**
  String get nobodyKnows;

  /// No description provided for @nobodyScored.
  ///
  /// In es, this message translates to:
  /// **'Nadie acertó'**
  String get nobodyScored;

  /// No description provided for @rivalsScore.
  ///
  /// In es, this message translates to:
  /// **'No acertó: 1 punto para cada rival'**
  String get rivalsScore;

  /// No description provided for @favorites.
  ///
  /// In es, this message translates to:
  /// **'Favoritos'**
  String get favorites;

  /// No description provided for @moreGames.
  ///
  /// In es, this message translates to:
  /// **'Más juegos'**
  String get moreGames;

  /// No description provided for @addFavorite.
  ///
  /// In es, this message translates to:
  /// **'Agregar a favoritos'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In es, this message translates to:
  /// **'Quitar de favoritos'**
  String get removeFavorite;

  /// No description provided for @memoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Memoria'**
  String get memoryTitle;

  /// No description provided for @memoryDescription.
  ///
  /// In es, this message translates to:
  /// **'Voltea las cartas y encuentra las parejas.'**
  String get memoryDescription;

  /// No description provided for @memoryPlayers.
  ///
  /// In es, this message translates to:
  /// **'Jugadores o equipos'**
  String get memoryPlayers;

  /// No description provided for @memoryPairs.
  ///
  /// In es, this message translates to:
  /// **'Parejas'**
  String get memoryPairs;

  /// No description provided for @memoryTurn.
  ///
  /// In es, this message translates to:
  /// **'Turno del {team}'**
  String memoryTurn(String team);

  /// No description provided for @memoryMoves.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 intento} other{{count} intentos}}'**
  String memoryMoves(int count);

  /// No description provided for @memoryBest.
  ///
  /// In es, this message translates to:
  /// **'Récord: {moves}'**
  String memoryBest(String moves);

  /// No description provided for @memorySteps.
  ///
  /// In es, this message translates to:
  /// **'Elige cuántos juegan y cuántas parejas hay.\nEn tu turno, voltea dos cartas.\nSi son iguales, ganas la pareja y juegas otra vez.\nSi son distintas, se esconden y le toca al siguiente.'**
  String get memorySteps;

  /// No description provided for @memoryGoal.
  ///
  /// In es, this message translates to:
  /// **'Quien encuentre más parejas. Si juegas a solas, trata de usar menos intentos que en tu récord.'**
  String get memoryGoal;

  /// No description provided for @memoryTip.
  ///
  /// In es, this message translates to:
  /// **'Fíjate también en las cartas que voltean los demás.'**
  String get memoryTip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
