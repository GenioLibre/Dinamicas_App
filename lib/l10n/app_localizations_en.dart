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
  String get winFull => '🎉 BINGO 🎉';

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
  String get teamRed => 'Red Team';

  @override
  String get teamBlue => 'Blue Team';

  @override
  String get teamYellow => 'Yellow Team';

  @override
  String get teamGreen => 'Green Team';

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
  String get limitPasses => 'Limit skips';

  @override
  String get passesPerTurn => 'Skips per turn';

  @override
  String get fewer => 'Fewer';

  @override
  String get more => 'More';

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
  String get fixWords => 'Confirm the words they guessed.';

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
  String get medium => 'Medium';

  @override
  String get expert => 'Expert';

  @override
  String letterRange(int min, int max) {
    return '$min to $max letters';
  }

  @override
  String letterMinimum(int min) {
    return '$min letters or more';
  }

  @override
  String record(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Record: $count floors',
      one: 'Record: 1 floor',
      zero: 'No record yet',
    );
    return '$_temp0';
  }

  @override
  String floors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count floors',
      one: '1 floor',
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
  String get timeUp => 'Time\'s up!';

  @override
  String get wellDone => 'Well done!';

  @override
  String get theWordWas => 'The word was';

  @override
  String get nextWord => 'Next word';

  @override
  String get seeTower => 'See my tower';

  @override
  String get yourTower => 'Your tower';

  @override
  String get newRecord => 'New record!';

  @override
  String get emptyTower => 'No floors this time. Try again!';

  @override
  String get wordTime => 'Time per word';

  @override
  String get leaveTower => 'This game will end. Your record is saved.';

  @override
  String get chooseLevel => 'Choose a level';

  @override
  String get giveUp => 'I don\'t know';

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
  String get showCategory => 'Show category';

  @override
  String get showCategoryDetail => 'Says if it is a name, a place, a verb…';

  @override
  String categoryIs(String name) {
    return 'Category: $name';
  }

  @override
  String get categoryName => 'Name';

  @override
  String get categoryPlace => 'Place';

  @override
  String get categoryPeople => 'Role or group';

  @override
  String get categoryBook => 'Book of the Bible';

  @override
  String get categoryThing => 'Object';

  @override
  String get categoryFood => 'Food';

  @override
  String get categoryNature => 'Nature';

  @override
  String get categoryFeeling => 'Feeling or virtue';

  @override
  String get categoryVerb => 'Verb';

  @override
  String get categoryEvent => 'Event';

  @override
  String get categoryBelief => 'Teaching';

  @override
  String get endMatch => 'End the game';

  @override
  String get endMatchQuestion => 'End the game?';

  @override
  String get endMatchMessage => 'You will see the summary and who won.';

  @override
  String get endMatchUneven =>
      'Note: not every team has played the same number of turns.';

  @override
  String get endMatchAction => 'End';

  @override
  String get categoryAnimal => 'Animal';

  @override
  String get categoryParable => 'Parable';

  @override
  String categoryCount(int count, int total) {
    return '$count of $total selected';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get selectNone => 'Clear all';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '1 word',
    );
    return '$_temp0';
  }

  @override
  String get needCategories => 'Select more categories for this level';

  @override
  String get soundOn => 'Turn sound on';

  @override
  String get soundOff => 'Mute';

  @override
  String get impostorTitle => 'The Impostor';

  @override
  String get impostorDescription => 'One is faking the word. Find out who!';

  @override
  String get players => 'Players';

  @override
  String playerNumber(int number) {
    return 'Player $number';
  }

  @override
  String get addPlayer => 'Add player';

  @override
  String get removePlayer => 'Remove player';

  @override
  String get impostors => 'Impostors';

  @override
  String twoNeeds(int count) {
    return 'You need $count players for 2 impostors.';
  }

  @override
  String get impostorHint => 'The impostor sees the category';

  @override
  String get impostorHintDetail => 'Easier for them. Good for a first game.';

  @override
  String get passTo => 'Pass the phone to';

  @override
  String get onlyYou => 'No one else should look.';

  @override
  String get seeSecret => 'See my word';

  @override
  String get yourWord => 'The secret word is';

  @override
  String get youAreImpostor => 'You are the impostor';

  @override
  String get pretend => 'Pretend you know the word.';

  @override
  String yourPartner(String name) {
    return 'The other impostor is $name';
  }

  @override
  String get hideSecret => 'Got it, hide it';

  @override
  String roundNumber(int number) {
    return 'Round $number';
  }

  @override
  String get giveClues =>
      'Each player says one single word as a clue, in this order:';

  @override
  String get startTalk => 'All clues are given';

  @override
  String get whoIsIt => 'Who is the impostor?';

  @override
  String get talkNow => 'Talk it over and decide who to vote for.';

  @override
  String get voteNow => 'Vote';

  @override
  String get voteTitle => 'Who is voted out?';

  @override
  String get voteHelp =>
      'Everyone points at once. Tap the one with most votes.';

  @override
  String voteOut(String name) {
    return 'Vote out $name';
  }

  @override
  String get choosePlayer => 'Tap a player';

  @override
  String get nobodyOut => 'Tie: no one leaves';

  @override
  String get wasInnocent => 'Was not the impostor';

  @override
  String get wasImpostor => 'Was the impostor!';

  @override
  String playersLeft(int count) {
    return '$count players left';
  }

  @override
  String get nextRound => 'Next round';

  @override
  String get seeWinner => 'See who won';

  @override
  String get lastChance => 'Last chance';

  @override
  String lastChanceHelp(String name) {
    return '$name, say the secret word out loud. If you get it right, you win.';
  }

  @override
  String get guessRight => 'Got it right';

  @override
  String get guessWrong => 'Got it wrong';

  @override
  String get groupWins => 'The group wins!';

  @override
  String impostorWins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The impostors win!',
      one: 'The impostor wins!',
    );
    return '$_temp0';
  }

  @override
  String impostorWas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The impostors were',
      one: 'The impostor was',
    );
    return '$_temp0';
  }

  @override
  String get leaveImpostor => 'This game will end.';

  @override
  String get instructions => 'How to play';

  @override
  String get whoWins => 'Who wins';

  @override
  String get understood => 'Got it';

  @override
  String get bingoSteps =>
      'One person is the caller. Everyone else plays, each with their own phone or a printed board.\nThe caller draws the cards and reads each name out loud.\nIf the card is on your board, tap it to mark it.\nWhen you complete a line, shout: Bingo!';

  @override
  String get bingoGoal =>
      'Before you start, agree on how to win: a row or column, a diagonal, or the full board.';

  @override
  String get bingoTip =>
      'To check a winner, the caller taps “End game” and sees every card that was drawn.';

  @override
  String get charadesSteps =>
      'Split into teams. One team plays each turn, and one of its members acts.\nOnly the actor sees the word. No talking and no sounds.\nIf the team guesses it, tap “Got it”. If it is too hard, tap “Skip”. You can limit the skips per turn.\nWhen time is up, confirm the words and hand the phone to the next team.';

  @override
  String charadesGoal(int rounds) {
    return 'Each guessed word is one point. After $rounds rounds, the team with the most points wins.';
  }

  @override
  String get charadesTip =>
      'Short on time? “End the game” shows the final score before all rounds are played.';

  @override
  String unscrambleSteps(int lives) {
    return 'Choose the categories, the time and a level.\nTap the letters in order to form the word. If you make a mistake, tap a letter to remove it.\nEach correct word adds a floor to your tower.\nIf you don\'t know the word, tap “I don\'t know”. You can only skip $lives times.';
  }

  @override
  String get unscrambleGoal =>
      'Build the tallest tower and beat your record. If time runs out, the game ends.';

  @override
  String unscrambleTip(int helps) {
    return '“Hint” explains the word and “Letter” places one for you. You get $helps helps per game.';
  }

  @override
  String get impostorSteps =>
      'Pass the phone around. Everyone sees the same secret word, except the impostor.\nTaking turns, each player says one single word as a clue. The impostor pretends.\nDiscuss for one minute and vote. The player with the most votes is out, and the app reveals who they were.\nIf it wasn\'t the impostor, play another round with the same word.';

  @override
  String get impostorGoal =>
      'The group, if they vote out the impostor. The impostor, if they make it to the end or guess the word when caught.';

  @override
  String get impostorTip =>
      'Give clues that are not too obvious and not too odd. Players who are out stay quiet.';

  @override
  String get endGame => 'End game';

  @override
  String get keepPlaying => 'Keep playing';

  @override
  String get review => 'Check';

  @override
  String get backToBoard => 'Back to the board';

  @override
  String drawnCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards drawn',
      one: '1 card drawn',
    );
    return '$_temp0';
  }

  @override
  String get drawnCardsHelp =>
      'Look for the winner\'s cards here and tap the ones you find. If one is missing, it was not drawn.';

  @override
  String get reviewHelp =>
      'Read these cards to the caller and tap the ones that were drawn.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get adChoices => 'Change ad choices';

  @override
  String get privacyText =>
      'We don\'t ask you to sign up and we don\'t create accounts. We don\'t collect your name, email or contacts.\nPlayer names, records and games are stored only on your phone. They are deleted when you uninstall the app or clear its data.\nThe app shows ads from Google AdMob. To show them and prevent fraud, Google may receive data such as your IP address, device identifiers, phone model, approximate location and whether you tapped an ad.\nWe request non-personalized ads suitable for all audiences. In some countries we will ask you before showing them.\nGoogle explains how it uses this data at policies.google.com/technologies/partner-sites.\nThe app is not directed at children under 13.\nFor privacy questions or requests: github.com/GenioLibre/Dinamicas_App/issues.';

  @override
  String get hiddenTitle => 'Hidden Card';

  @override
  String get hiddenDescription => 'Name the card before all the squares open.';

  @override
  String get hiddenEasy => 'Squares open one by one. Choose from 4 names.';

  @override
  String get hiddenMedium =>
      'Behind the squares, the picture is blurry, zoomed in, in negative or upside down. Answer out loud.';

  @override
  String get hiddenHard =>
      'Stronger effects, swirls, and half the cards upside down. Answer out loud.';

  @override
  String hiddenSteps(int seconds) {
    return 'Form the teams. Each one has a button in its color.\nThe card starts covered and its squares open one by one. On Medium and Hard, the picture behind them is altered too.\nIf your team recognizes it, tap your button. You have $seconds seconds to answer.\nOn Easy you choose from 4 names. On the other levels you say it out loud and then look at the card.';
  }

  @override
  String hiddenGoal(int cards) {
    return 'The fewer squares open, the more points: from 5 down to 1. After $cards cards, the team with the most points wins.';
  }

  @override
  String get hiddenTip =>
      'If you miss on Easy, you are out for that card and the others keep playing. On the other levels, each rival gets 1 point.';

  @override
  String get seeCard => 'See the card';

  @override
  String get sayName => 'Say the name out loud, then look at the card.';

  @override
  String teamGuessed(String team) {
    return 'Did the $team get it?';
  }

  @override
  String get nobodyKnows => 'Nobody knows';

  @override
  String get nobodyScored => 'Nobody got it';

  @override
  String get rivalsScore => 'Wrong: 1 point for each rival';

  @override
  String get favorites => 'Favorites';

  @override
  String get moreGames => 'More games';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get memoryTitle => 'Memory';

  @override
  String get memoryDescription => 'Flip the cards and find the pairs.';

  @override
  String get memoryPlayers => 'Players or teams';

  @override
  String get memoryPairs => 'Pairs';

  @override
  String memoryTurn(String team) {
    return '$team\'s turn';
  }

  @override
  String memoryMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tries',
      one: '1 try',
    );
    return '$_temp0';
  }

  @override
  String memoryBest(String moves) {
    return 'Best: $moves';
  }

  @override
  String get memorySteps =>
      'Choose how many are playing and how many pairs there are.\nOn your turn, flip two cards.\nIf they match, you win the pair and play again.\nIf they don\'t, they are hidden and the next player goes.';

  @override
  String get memoryGoal =>
      'Whoever finds the most pairs. Playing alone, try to beat your best number of tries.';

  @override
  String get memoryTip => 'Watch the cards the others flip, too.';
}
