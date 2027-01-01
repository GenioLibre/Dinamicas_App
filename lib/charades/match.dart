import 'dart:math';
import 'dart:ui';

import '../models/saved_game.dart';
import 'words.dart';

enum CharadesLevel { easy, hard, all }

enum CharadesTeam {
  red(Color(0xFFB3263E)),
  blue(Color(0xFF2F4FA8)),
  yellow(Color(0xFFF4B942), onFill: Color(0xFF2A1638), text: Color(0xFF8A5C00)),
  green(Color(0xFF2B7A57));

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
/// Separa las parecidas, como «Zaqueo» y «Zaqueo sube al árbol».
class WordDeck {
  /// Cuántas palabras atrás se mira para no sacar una parecida.
  static const _memory = 12;

  final List<String> _all;
  final Random _random;
  final List<String> _left = [];
  final List<String> _recent = [];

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
    if (_left.isEmpty) _refill();
    var word = _left.first;
    var best = -1;
    for (final candidate in _left) {
      final distance = _distance(candidate);
      if (distance > best) (word, best) = (candidate, distance);
      if (best == _memory) break;
    }
    _left.remove(word);

    _recent.add(word);
    if (_recent.length > _memory) _recent.removeAt(0);
    SavedGame.usedWords = SavedGame.usedWords..add(word);
    return word;
  }

  /// Hace cuántas palabras salió una parecida, hasta [_memory].
  int _distance(String word) {
    final keys = _keys(word);
    final last = _recent.lastIndexWhere(
      (other) => _keys(other).any(keys.contains),
    );
    return last < 0 ? _memory : _recent.length - 1 - last;
  }

  void _refill() {
    final used = SavedGame.usedWords;
    _left.addAll(_all.where((word) => !used.contains(word)));
    if (_left.isNotEmpty) {
      _left.shuffle(_random);
      return;
    }
    // Ya salieron todas: vuelven primero las que salieron hace más tiempo.
    final oldest = used.where(_all.toSet().contains).toList();
    final half = oldest.length ~/ 2;
    _left
      ..addAll(oldest.take(half).toList()..shuffle(_random))
      ..addAll(oldest.skip(half).toList()..shuffle(_random));
    SavedGame.usedWords = used.difference(_all.toSet());
  }

  /// Partes que hacen parecidas a dos palabras, sin artículos ni plurales.
  static Set<String> _keys(String word) => {
    for (final part in word.toLowerCase().split(RegExp(r"[ ']")))
      if (part.length > 2 && !_common.contains(part))
        part.replaceFirst(RegExp(r's$'), ''),
  };

  static const _common = {
    'los', 'las', 'del', 'una', 'con', 'por', 'sus', 'jesús', //
    'the', 'and', 'his', 'her', 'with', 'jesus',
    'dos', 'das', 'uma', 'com', 'seu', 'sua',
  };
}

/// Equipos de una partida y sus puntos.
class TeamScores {
  final List<CharadesTeam> teams;
  final List<int> scores;

  TeamScores(int teamCount)
    : teams = CharadesTeam.values.take(teamCount).toList(),
      scores = List.filled(teamCount, 0);

  /// Equipos con el puntaje más alto; más de uno es empate.
  List<CharadesTeam> get winners {
    final best = scores.reduce(max);
    return [
      for (final (i, team) in teams.indexed)
        if (scores[i] == best) team,
    ];
  }
}

/// Marcador y orden de turnos de una partida.
class CharadesMatch extends TeamScores {
  static const rounds = 3;

  int _turn = 0;
  bool _ended = false;

  CharadesMatch(super.teamCount);

  bool get started => _turn > 0;

  /// Si todos los equipos han jugado los mismos turnos.
  bool get even => _turn % teams.length == 0;

  bool get finished => _ended || _turn >= rounds * teams.length;
  bool get lastTurn => _turn == rounds * teams.length - 1;
  int get round => _turn ~/ teams.length + 1;
  CharadesTeam get team => teams[_turn % teams.length];

  void finishTurn(List<TurnWord> words) {
    scores[_turn % teams.length] += words.where((w) => w.guessed).length;
    _turn++;
  }

  /// Termina antes de completar las rondas.
  void end() => _ended = true;
}
