import 'package:flutter/widgets.dart';

import '../charades/match.dart';
import '../charades/words.dart' as es;
import '../charades/words_en.dart' as en;
import '../charades/words_pt.dart' as pt;
import '../models/bingo_win.dart';
import '../models/card.dart';
import 'app_localizations.dart';
import 'card_names.dart';

export 'app_localizations.dart';

/// Para agregar un idioma: su `app_xx.arb`, sus nombres de cartas en
/// `card_names.dart`, sus palabras en `charades/` y su nombre aquí.
const languageNames = {'es': 'Español', 'en': 'English', 'pt': 'Português'};

/// Idioma elegido en el menú; null sigue al teléfono.
final appLanguage = ValueNotifier<String?>(null);

extension LocalizedContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Textos del contenido de los juegos.
extension LocalizedContent on AppLocalizations {
  String cardName(BingoCard card) =>
      cardNames[localeName]?[card.number] ?? card.name;

  List<es.CharadesCategory> get charadesCategories => switch (localeName) {
    'en' => en.charadesCategories,
    'pt' => pt.charadesCategories,
    _ => es.charadesCategories,
  };

  String teamName(CharadesTeam team) => switch (team) {
    CharadesTeam.purple => teamPurple,
    CharadesTeam.gold => teamGold,
    CharadesTeam.pink => teamPink,
    CharadesTeam.gray => teamGray,
  };

  String levelName(CharadesLevel level) => switch (level) {
    CharadesLevel.easy => easy,
    CharadesLevel.hard => hard,
    CharadesLevel.all => all,
  };

  String winTitle(BingoWin win) => switch (win) {
    BingoWin.row || BingoWin.column => winLine,
    BingoWin.diagonal => winDiagonal,
    BingoWin.full => winFull,
  };

  String winMessage(BingoWin win) => switch (win) {
    BingoWin.row => winRowMessage,
    BingoWin.column => winColumnMessage,
    BingoWin.diagonal => winDiagonalMessage,
    BingoWin.full => winFullMessage,
  };
}
