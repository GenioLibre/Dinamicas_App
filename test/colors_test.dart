import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cartas_cristianas/charades/match.dart';
import 'package:cartas_cristianas/theme.dart';

double _contrast(Color a, Color b) {
  final (x, y) = (a.computeLuminance(), b.computeLuminance());
  return (max(x, y) + 0.05) / (min(x, y) + 0.05);
}

void main() {
  test('Todo texto se lee sobre su fondo', () {
    final pairs = {
      'blanco sobre púrpura': (Colors.white, AppColors.purple),
      'texto sobre oro': (AppColors.onGold, AppColors.gold),
      'texto suave': (AppColors.inkSoft, AppColors.surface),
      for (final team in CharadesTeam.values) ...{
        '${team.name}: sobre su color': (team.onFill, team.fill),
        '${team.name}: sobre blanco': (team.text, Colors.white),
      },
    };
    for (final MapEntry(key: name, value: (text, back)) in pairs.entries) {
      expect(_contrast(text, back), greaterThanOrEqualTo(4.5), reason: name);
    }
  });
}
