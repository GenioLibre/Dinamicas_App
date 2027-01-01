import 'dart:math';

import '../charades/match.dart';
import '../models/card.dart';
import '../models/saved_game.dart';

enum HiddenLevel {
  easy(Duration(seconds: 1)),
  medium(Duration(milliseconds: 1500)),
  hard(Duration(milliseconds: 1500));

  const HiddenLevel(this.pace);

  /// Cada cuánto se abre un cuadro.
  final Duration pace;

  /// Si se elige entre varios nombres, en vez de decirlo en voz alta.
  bool get hasOptions => this == easy;
}

/// Lo que altera la imagen detrás de los cuadros.
enum HiddenEffect { none, blur, zoom, negative, swirl }

/// Una carta tapada: cómo se altera y en qué orden se abre.
class HiddenRound {
  static const columns = 4;
  static const rows = 6;
  static const tiles = columns * rows;

  final BingoCard card;
  final HiddenEffect effect;
  final bool upsideDown;

  /// Fuerza del efecto, de 0 a 1.
  final double strength;

  /// Punto que amplía el zoom, de -1 a 1.
  final double focusX;
  final double focusY;

  /// Orden en que se abren los cuadros.
  final List<int> order;

  /// Nombres para elegir; vacío si se responde en voz alta.
  final List<BingoCard> options;

  const HiddenRound({
    required this.card,
    required this.effect,
    required this.upsideDown,
    required this.strength,
    required this.focusX,
    required this.focusY,
    required this.order,
    required this.options,
  });

  /// De 5 puntos, casi todo tapado, a 1 con todo abierto.
  static int pointsFor(int opened) => max(1, 5 - opened * 4 ~/ tiles);
}

/// Marcador y cartas de una partida de Carta Oculta.
class HiddenMatch extends TeamScores {
  static const cards = 10;

  final List<HiddenRound> rounds;

  HiddenMatch(super.teamCount, HiddenLevel level, {Random? random})
    : rounds = _deal(level, random ?? Random());

  /// La respuesta fue en voz alta y ya se vio la carta.
  /// Si falló, cada rival gana un punto.
  void judge(CharadesTeam team, {required bool right, required int points}) {
    for (final (i, other) in teams.indexed) {
      if (right && other == team) scores[i] += points;
      if (!right && other != team) scores[i] += 1;
    }
  }

  static List<HiddenRound> _deal(HiddenLevel level, Random random) {
    // Cada carta: un efecto y si va de cabeza.
    final twists = switch (level) {
      HiddenLevel.easy => [(HiddenEffect.none, false)],
      HiddenLevel.medium => [
        (HiddenEffect.blur, false),
        (HiddenEffect.zoom, false),
        (HiddenEffect.negative, false),
        (HiddenEffect.none, true),
      ],
      HiddenLevel.hard => [
        for (final effect in HiddenEffect.values)
          if (effect != HiddenEffect.none) ...[(effect, false), (effect, true)],
      ],
    };
    final bag = <(HiddenEffect, bool)>[];
    return [
      for (final card in _draw(random))
        () {
          if (bag.isEmpty) bag.addAll([...twists]..shuffle(random));
          final (effect, upsideDown) = bag.removeLast();
          final others = bingoCards.where((c) => c != card).toList()
            ..shuffle(random);
          return HiddenRound(
            card: card,
            effect: effect,
            upsideDown: upsideDown,
            strength: level == HiddenLevel.hard ? 1 : 0.6,
            focusX: random.nextDouble() - 0.5,
            focusY: random.nextDouble() - 0.5,
            order: List.generate(HiddenRound.tiles, (i) => i)..shuffle(random),
            options: level.hasOptions
                ? ([card, ...others.take(3)]..shuffle(random))
                : const [],
          );
        }(),
    ];
  }

  /// No repite cartas hasta que salen todas, ni entre partidas.
  static List<BingoCard> _draw(Random random) {
    final used = SavedGame.usedHidden.toSet();
    final fresh = bingoCards.where((c) => !used.contains(c.number)).toList()
      ..shuffle(random);
    final drawn = fresh.take(cards).toList();
    if (drawn.length < cards) {
      used.clear();
      final rest = bingoCards.where((c) => !drawn.contains(c)).toList()
        ..shuffle(random);
      drawn.addAll(rest.take(cards - drawn.length));
    }
    SavedGame.usedHidden = [...used, for (final card in drawn) card.number];
    return drawn;
  }
}
