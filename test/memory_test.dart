import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/charades/match.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/memory/match.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/memory_page.dart';
import 'package:cartas_cristianas/sounds.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/memory_card.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SavedGame.init();
    playSound = (_) {};
  });

  test('Reparte cada carta dos veces', () {
    for (final size in MemorySize.values) {
      final cards = MemoryBoard(size).cards;
      expect(cards.length, size.pairs * 2);
      for (final card in cards) {
        expect(cards.where((c) => c == card).length, 2);
      }
    }
  });

  test('La pareja queda a la vista; con dos distintas hay que esperar', () {
    final board = MemoryBoard(MemorySize.small);
    final first = board.cards.first;
    final twin = board.cards.lastIndexOf(first);
    final others = [
      for (var i = 0; i < 12; i++)
        if (board.cards[i] != first) i,
    ];
    expect(board.flip(0), MemoryFlip.first);
    expect(board.flip(0), MemoryFlip.ignored);
    expect(board.flip(twin), MemoryFlip.pair);
    expect(board.flip(twin), MemoryFlip.ignored);
    board.flip(others.first);
    final different = others.firstWhere(
      (i) => board.cards[i] != board.cards[others.first],
    );
    expect(board.flip(different), MemoryFlip.miss);
    expect(
      board.flip(others.firstWhere((i) => !board.up.contains(i))),
      MemoryFlip.ignored,
    );
  });

  test('Gana el menor tiempo', () {
    final match = MemoryMatch(3)..times.addAll([653, 421, 700]);
    expect(match.finished, isTrue);
    expect(match.winners, [CharadesTeam.blue]);
    expect(match.ranking.map((r) => r.$1), [
      CharadesTeam.blue,
      CharadesTeam.red,
      CharadesTeam.yellow,
    ]);
    match.times[0] = 421;
    expect(match.winners.length, 2);
    expect(MemoryMatch.format(653), '1:05.3');
    expect(MemoryMatch.format(7), '0:00.7');
  });

  Future<void> open(
    WidgetTester tester,
    String code,
    int teams,
    MemorySize size,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(code),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildTheme(),
        home: MemoryPage(teamCount: teams, size: size),
      ),
    );
    await tester.pump();
  }

  List<MemoryCard> cards(WidgetTester tester) =>
      tester.widgetList<MemoryCard>(find.byType(MemoryCard)).toList();

  Future<void> tap(WidgetTester tester, int index) async {
    await tester.tap(find.byType(MemoryCard).at(index), warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 300));
  }

  /// Completa el cuadro: cada pareja toma 6 décimas.
  Future<void> findAll(WidgetTester tester) async {
    final all = cards(tester);
    for (var i = 0; i < all.length; i++) {
      final twin = all.lastIndexWhere((c) => c.card == all[i].card);
      if (twin == i) continue;
      await tap(tester, i);
      await tap(tester, twin);
    }
    await tester.pump(MemoryPage.admire);
    await tester.pumpAndSettle();
  }

  for (final code in languageNames.keys) {
    final l10n = lookupAppLocalizations(Locale(code));

    testWidgets('$code: cuatro equipos contra el reloj', (tester) async {
      await open(tester, code, 4, MemorySize.large);
      for (final (i, team) in [
        l10n.teamRed,
        l10n.teamBlue,
        l10n.teamYellow,
        l10n.teamGreen,
      ].indexed) {
        expect(find.text(team), findsOneWidget);
        // Mientras no empieza, el reloj no corre.
        await tester.pump(const Duration(seconds: 20));
        await tester.tap(find.text(l10n.startTurn));
        await tester.pump();
        // El azul es el único que no se demora.
        if (i != 1) await tester.pump(Duration(seconds: 5 + i));
        await findAll(tester);
      }
      expect(find.text(l10n.winner(l10n.teamBlue)), findsOneWidget);
      double top(String team) => tester.getTopLeft(find.text(team)).dy;
      expect(top(l10n.teamBlue), lessThan(top(l10n.teamRed)));
      expect(top(l10n.teamRed), lessThan(top(l10n.teamYellow)));
      expect(top(l10n.teamYellow), lessThan(top(l10n.teamGreen)));
    });

    testWidgets('$code: a solas, con récord y pausa', (tester) async {
      await open(tester, code, 1, MemorySize.small);
      await tester.tap(find.text(l10n.start));
      await tester.pump();
      await findAll(tester);
      expect(find.text(l10n.newRecord), findsOneWidget);
      final record = SavedGame.memoryRecord(6)!;
      expect(record, inInclusiveRange(30, 36));

      await tester.tap(find.text(l10n.playAgain));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.start));
      await tester.pump();
      final all = cards(tester);
      await tap(tester, 0);
      await tap(tester, all.indexWhere((c) => c.card != all.first.card));
      expect(cards(tester).where((c) => c.shown).length, 2);
      await tester.pump(MemoryPage.look);
      expect(cards(tester).where((c) => c.shown), isEmpty);

      // En pausa se tapan las cartas y el tiempo no cuenta.
      await tap(tester, 0);
      expect(cards(tester).where((c) => c.shown).length, 1);
      await tester.tap(find.byTooltip(l10n.pause));
      await tester.pump(const Duration(minutes: 5));
      expect(cards(tester).where((c) => c.shown), isEmpty);
      await tap(tester, 0);
      expect(cards(tester).where((c) => c.shown), isEmpty);
      await tester.tap(find.text(l10n.resume));
      await tester.pump();
      await tap(tester, all.lastIndexWhere((c) => c.card == all.first.card));
      await findAll(tester);
      expect(
        find.text(l10n.memoryBest(MemoryMatch.format(record))),
        findsOneWidget,
      );
      expect(SavedGame.memoryRecord(6), record);
    });
  }
}
