import 'dart:math';
import 'dart:ui';

import '../models/saved_game.dart';
import 'words.dart';

enum CharadesLevel { easy, hard, all }

enum CharadesTeam {
  purple(Color(0xFF5A2A82)),
  gold(Color(0xFFF4B942), onFill: Color(0xFF2A1638), text: Color(0xFF8A5C00)),
  pink(Color(0xFFB03A78)),
  gray(Color(0xFF5B5566));

  const CharadesTeam(
    this.fill, {
    this.onFill = const Color(0xFFFFFFFF),
    Color? text,
  }) : text = text ?? fill;

  /// Fondo del equipo.
  final Color fill;

  /// Texto sobre [fill].
  final Color onFill;

  /// Color del equipo para texto sobre blanco.
  final Color text;
}

/// Una palabra mostrada en el turno y si el equipo la adivinó.
class TurnWord {
  final String text;
  bool guessed;

  TurnWord(this.text, {required this.guessed});
}

/// Mazo que no repite palabras hasta que salen todas, ni entre partidas.
class WordDeck {
  final List<String> _all;
  final Random _random;
  final List<String> _left = [];

  WordDeck(
    List<CharadesCategory> categories,
    CharadesLevel level, {
    Random? random,
  }) : _random = random ?? Random(),
       _all = [
         for (final category in categories) ...[
           if (level != CharadesLevel.hard) ...category.easy,
           if (level != CharadesLevel.easy) ...category.hard,
         ],
       ] {
    if (_all.isEmpty) throw ArgumentError('Hace falta al menos una categoría');
  }

  String next() {
    if (_left.isEmpty) {
      final used = SavedGame.usedWords;
      _left.addAll(_all.where((word) => !used.contains(word)));
      if (_left.isEmpty) {
        SavedGame.usedWords = used.difference(_all.toSet());
        _left.addAll(_all);
      }
      _left.shuffle(_random);
    }
    final word = _left.removeLast();
    SavedGame.usedWords = SavedGame.usedWords..add(word);
    return word;
  }
}

/// Marcador y orden de turnos de una partida.
class CharadesMatch {
  static const rounds = 3;

  final List<CharadesTeam> teams;
  final List<int> scores;
  int _turn = 0;

  CharadesMatch(int teamCount)
    : teams = CharadesTeam.values.take(teamCount).toList(),
      scores = List.filled(teamCount, 0);

  bool get finished => _turn >= rounds * teams.length;
  bool get lastTurn => _turn == rounds * teams.length - 1;
  int get round => _turn ~/ teams.length + 1;
  CharadesTeam get team => teams[_turn % teams.length];

  void finishTurn(List<TurnWord> words) {
    scores[_turn % teams.length] += words.where((w) => w.guessed).length;
    _turn++;
  }

  /// Equipos con el puntaje más alto; más de uno es empate.
  List<CharadesTeam> get winners {
    final best = scores.reduce(max);
    return [
      for (final (i, team) in teams.indexed)
        if (scores[i] == best) team,
    ];
  }
}
