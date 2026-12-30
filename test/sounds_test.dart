import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/player_page.dart';
import 'package:cartas_cristianas/pages/unscramble_page.dart';
import 'package:cartas_cristianas/sounds.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/unscramble/puzzle.dart';

void main() {
  final played = <Sound>[];

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'instrucciones.vistas': ['bingo', 'charada', 'descifralo', 'impostor'],
    });
    await SavedGame.init();
    appLanguage.value = 'es';
    played.clear();
    playSound = played.add;
  });

  Future<void> pump(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildTheme(),
        home: page,
      ),
    );
    await tester.pump();
  }

  test('Cada sonido tiene su archivo', () {
    for (final sound in Sound.values) {
      final file = File('assets/sonidos/${sound.file}.wav');
      expect(file.existsSync(), isTrue, reason: sound.file);
    }
  });

  testWidgets('El botón del menú silencia, y se recuerda', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byTooltip('Silenciar'));
    await tester.pump();
    expect(SavedGame.muted, isTrue);
    expect(played, isEmpty);
    await tester.tap(find.byTooltip('Activar sonido'));
    await tester.pump();
    expect(SavedGame.muted, isFalse);
    expect(played, [Sound.correct]);
  });

  testWidgets('Descífralo: error, acierto, reloj y victoria', (tester) async {
    const word = ScrambleWord('Noé', 'Hizo un arca', {ScrambleCategory.name});
    await pump(
      tester,
      UnscramblePage(
        level: ScrambleLevel.easy,
        seconds: 30,
        deck: ScrambleDeck([word]),
      ),
    );
    Future<void> tapTile(String letter) async {
      final tiles = find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('tile'),
      );
      await tester.tap(find.descendant(of: tiles, matching: find.text(letter)));
      await tester.pump();
    }

    for (final letter in ['O', 'N', 'E']) {
      await tapTile(letter);
    }
    expect(played, [Sound.wrong]);
    for (final slot in ['slot0', 'slot1', 'slot2']) {
      await tester.tap(find.byKey(ValueKey(slot)));
      await tester.pump();
    }
    for (final letter in ['N', 'O', 'E']) {
      await tapTile(letter);
    }
    expect(played, [Sound.wrong, Sound.correct]);

    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente palabra'));
    await tester.pump();
    played.clear();
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(played, [...List.filled(tickSeconds, Sound.tick), Sound.timeUp]);
    played.clear();
    await tester.tap(find.text('Ver mi torre'));
    await tester.pumpAndSettle();
    expect(played, [Sound.win]);
  });

  testWidgets('Bingo: una línea suena a logro y el tablero a victoria', (
    tester,
  ) async {
    SavedGame.board = [for (var i = 1; i <= 9; i++) i];
    SavedGame.marked = [0, 1];
    await pump(tester, const PlayerPage());
    final cards = find.byType(GestureDetector);
    Future<void> mark(int cell) async {
      await tester.tap(
        find.descendant(of: find.byType(GridView), matching: cards).at(cell),
      );
      await tester.pumpAndSettle();
    }

    await mark(2);
    expect(played, [Sound.achievement]);
    await tester.tap(find.text('Seguir jugando'));
    await tester.pumpAndSettle();

    played.clear();
    SavedGame.marked = [0, 1, 2, 3, 4, 5, 6, 7];
    await tester.pumpWidget(const SizedBox());
    await pump(tester, const PlayerPage());
    await mark(8);
    expect(played, [Sound.win]);
  });
}
