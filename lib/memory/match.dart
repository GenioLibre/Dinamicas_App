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

/// El cuadro de cartas que completa un equipo en su turno.
class MemoryBoard {
  final List<BingoCard> cards;
  final Set<int> found = {};

  /// Cartas volteadas en este intento.
  final List<int> up = [];

  MemoryBoard(MemorySize size, {Random? random})
    : cards = _deal(size.pairs, random ?? Random());

  bool get finished => found.length == cards.length;

  MemoryFlip flip(int index) {
    // Con dos cartas distintas a la vista hay que esconderlas para seguir.
    if (up.length == 2 || found.contains(index) || up.contains(index)) {
      return MemoryFlip.ignored;
    }
    up.add(index);
    if (up.length == 1) return MemoryFlip.first;
    if (cards[up.first] != cards[up.last]) return MemoryFlip.miss;
    found.addAll(up);
    up.clear();
    return MemoryFlip.pair;
  }

  static List<BingoCard> _deal(int pairs, Random random) {
    final chosen = ([...bingoCards]..shuffle(random)).take(pairs);
    return [...chosen, ...chosen]..shuffle(random);
  }
}

/// Turnos y tiempos, en décimas de segundo. Gana el menor.
class MemoryMatch {
  final List<CharadesTeam> teams;
  final List<int> times = [];

  MemoryMatch(int teamCount)
    : teams = CharadesTeam.values.take(teamCount).toList();

  bool get solo => teams.length == 1;
  bool get finished => times.length == teams.length;
  CharadesTeam get team => teams[times.length];

  /// Equipos que ya jugaron, del más rápido al más lento.
  List<(CharadesTeam, int)> get ranking =>
      [for (final (i, time) in times.indexed) (teams[i], time)]
        ..sort((a, b) => a.$2.compareTo(b.$2));

  /// Más de uno es empate.
  List<CharadesTeam> get winners {
    final best = times.reduce(min);
    return [
      for (final (i, time) in times.indexed)
        if (time == best) teams[i],
    ];
  }

  /// Con décimas: `1:05.3`.
  static String format(int tenths) => '${clock(tenths)}.${tenths % 10}';

  /// Sin décimas: `1:05`.
  static String clock(int tenths) =>
      '${tenths ~/ 600}:${'${tenths ~/ 10 % 60}'.padLeft(2, '0')}';
}
