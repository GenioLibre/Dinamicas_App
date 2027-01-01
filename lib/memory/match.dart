import 'dart:math';

import '../charades/match.dart';
import '../models/card.dart';

enum MemorySize {
  small(columns: 3, rows: 4),
  medium(columns: 4, rows: 5),
  large(columns: 5, rows: 6);

  const MemorySize({required this.columns, required this.rows});

  final int columns;
  final int rows;

  int get pairs => columns * rows ~/ 2;
}

/// Lo que pasó al tocar una carta.
enum MemoryFlip { ignored, first, pair, miss }

/// Mesa de Memoria. Con un solo equipo se cuentan los intentos.
class MemoryMatch extends TeamScores {
  final List<BingoCard> cards;

  /// Quién encontró cada carta; null si sigue en juego.
  final List<CharadesTeam?> owners;

  /// Cartas volteadas en este intento.
  final List<int> up = [];
  int _turn = 0;
  int moves = 0;

  MemoryMatch(super.teamCount, MemorySize size, {Random? random})
    : cards = _deal(size.pairs, random ?? Random()),
      owners = List.filled(size.pairs * 2, null);

  CharadesTeam get team => teams[_turn];
  bool get solo => teams.length == 1;
  bool get finished => !owners.contains(null);

  /// Dos cartas distintas a la vista: hay que esconderlas para seguir.
  bool get missed => up.length == 2;

  MemoryFlip flip(int index) {
    if (missed || owners[index] != null || up.contains(index)) {
      return MemoryFlip.ignored;
    }
    up.add(index);
    if (up.length == 1) return MemoryFlip.first;
    moves++;
    if (cards[up.first] != cards[up.last]) return MemoryFlip.miss;
    for (final found in up) {
      owners[found] = team;
    }
    scores[_turn]++;
    up.clear();
    return MemoryFlip.pair;
  }

  /// Esconde el intento fallido y pasa el turno.
  void hide() {
    up.clear();
    _turn = (_turn + 1) % teams.length;
  }

  static List<BingoCard> _deal(int pairs, Random random) {
    final chosen = ([...bingoCards]..shuffle(random)).take(pairs);
    return [...chosen, ...chosen]..shuffle(random);
  }
}
