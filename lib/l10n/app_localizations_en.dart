// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Christian Party Games';

  @override
  String get homeTitle => 'Christian\nParty Games';

  @override
  String get language => 'Language';

  @override
  String get chooseGame => 'Choose a game';

  @override
  String get bingoTitle => 'Christian Bingo';

  @override
  String get bingoDescription => 'Call the Bible cards and fill your board.';

  @override
  String get charadesTitle => 'Charades';

  @override
  String get charadesDescription =>
      'Act without talking so your team can guess.';

  @override
  String get printablesTitle => 'Printables';

  @override
  String get printablesDescription => 'Boards and cards to play on paper.';

  @override
  String get howToPlay => 'How will you play?';

  @override
  String get player => 'Player';

  @override
  String get playerDescription => 'Mark the cards you hear on your board.';

  @override
  String get moderator => 'Caller';

  @override
  String get moderatorDescription =>
      'Draw the cards and see the ones already called.';

  @override
  String cardCount(int number, int total) {
    return 'Card $number of $total';
  }

  @override
  String get nextCard => 'Next card';

  @override
  String get historyEmpty => 'Called cards will show up here';

  @override
  String get history => 'Already called';

  @override
  String get gameOver => 'Game over!';

  @override
  String get allCardsDrawn => 'All the cards have been called.';

  @override
  String get newGame => 'New game';

  @override
  String get newGameQuestion => 'New game?';

  @override
  String get startOver => 'Start over';

  @override
  String get cancel => 'Cancel';

  @override
  String get eraseHistory =>
      'The list of called cards for this game will be erased.';

  @override
  String get eraseMarks =>
      'Your marks will be erased and you will get a new board.';

  @override
  String get myBoard => 'My board';

  @override
  String markedCount(int number, int total) {
    return '$number of $total marked';
  }

  @override
  String get keepPlaying => 'Keep playing';

  @override
  String get winLine => 'Line!';

  @override
  String get winDiagonal => 'Diagonal!';

  @override
  String get winFull => '🎉 BINGO 🎉';

  @override
  String get winRowMessage => 'You completed a row.';

  @override
  String get winColumnMessage => 'You completed a column.';

  @override
  String get winDiagonalMessage => 'You completed a diagonal.';

  @override
  String get winFullMessage => 'You filled the whole board!';

  @override
  String get paperA4 => 'A4 paper';

  @override
  String get paperLetter => 'Letter paper';

  @override
  String get boards => 'Boards';

  @override
  String boardsDescription(int count) {
    return '$count cards per sheet. Every board is different.';
  }

  @override
  String get allCards => 'All the cards';

  @override
  String allCardsDescription(int cards, int sheets) {
    return 'All $cards cards to cut out and call. $sheets sheets.';
  }

  @override
  String get print => 'Print';

  @override
  String get sharePdf => 'Share PDF';

  @override
  String get pdfError => 'The PDF could not be created. Try fewer boards.';

  @override
  String boardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boards',
      one: '1 board',
    );
    return '$_temp0';
  }

  @override
  String get fewerBoards => 'Fewer boards';

  @override
  String get moreBoards => 'More boards';

  @override
  String boardNumber(int number) {
    return 'Board $number';
  }

  @override
  String get boardsFile => 'christian-bingo-boards';

  @override
  String get cardsFile => 'christian-bingo-cards';

  @override
  String charadesRules(int rounds) {
    return 'One person acts without talking and their team guesses. $rounds rounds.';
  }

  @override
  String get teams => 'Teams';

  @override
  String get turnTime => 'Time per turn';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get easy => 'Easy';

  @override
  String get hard => 'Hard';

  @override
  String get all => 'All';

  @override
  String get categories => 'Categories';

  @override
  String get chooseCategory => 'Choose a category';

  @override
  String get start => 'Start';

  @override
  String get teamPurple => 'Purple Team';

  @override
  String get teamGold => 'Gold Team';

  @override
  String get teamPink => 'Pink Team';

  @override
  String get teamGray => 'Gray Team';

  @override
  String round(int number, int total) {
    return 'Round $number of $total';
  }

  @override
  String get startTurn => 'Start turn';

  @override
  String get passPhone =>
      'Hand the phone to the person acting.\nEveryone else, no peeking.';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String seconds(int count) {
    return '$count seconds';
  }

  @override
  String get skip => 'Skip';

  @override
  String get guessed => 'Got it';

  @override
  String points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String get fixWords => 'Something wrong? Tap the word to fix it.';

  @override
  String get seeResult => 'See result';

  @override
  String get nextTeam => 'Next team';

  @override
  String get result => 'Result';

  @override
  String get tie => 'It\'s a tie!';

  @override
  String winner(String team) {
    return '$team\nwins!';
  }

  @override
  String get playAgain => 'Play again';

  @override
  String get leaveQuestion => 'Leave?';

  @override
  String get leaveMessage => 'The points from this game will be lost.';

  @override
  String get leave => 'Leave';

  @override
  String get unscrambleTitle => 'Unscramble It';

  @override
  String get unscrambleDescription =>
      'Put the letters in order before time runs out.';

  @override
  String unscrambleRules(int lives) {
    return 'Put the letters in order and write your scroll, one line per word. Miss $lives times and it\'s over.';
  }

  @override
  String get medium => 'Medium';

  @override
  String get expert => 'Expert';

  @override
  String letterRange(int min, int max, int seconds) {
    return '$min to $max letters, $seconds seconds';
  }

  @override
  String letterMinimum(int min, int seconds) {
    return '$min letters or more, $seconds seconds';
  }

  @override
  String record(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Record: $count lines',
      one: 'Record: 1 line',
      zero: 'No record yet',
    );
    return '$_temp0';
  }

  @override
  String lines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '1 line',
    );
    return '$_temp0';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lives left',
      one: '1 life left',
      zero: 'no lives left',
    );
    return '$_temp0';
  }

  @override
  String get tapLetters => 'Tap the letters in order';

  @override
  String get almost => 'Almost. Tap a letter to take it back.';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get hint => 'Hint';

  @override
  String get letter => 'Letter';

  @override
  String get giveUp => 'I don\'t know';

  @override
  String get wellDone => 'Well done!';

  @override
  String get theWordWas => 'The word was';

  @override
  String get nextWord => 'Next word';

  @override
  String get seeScroll => 'See my scroll';

  @override
  String get yourScroll => 'Your scroll';

  @override
  String get newRecord => 'New record!';

  @override
  String get emptyScroll => 'Blank this time. Try again!';

  @override
  String get leaveScroll => 'This game will end. Your record is saved.';
}
