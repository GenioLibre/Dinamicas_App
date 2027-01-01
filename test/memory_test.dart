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
import 'package:cartas_cristianas/widgets/team_towers.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SavedGame.init();
    playSound = (_) {};
  });

  test('Reparte cada carta dos veces', () {
    for (final size in MemorySize.values) {
      final cards = MemoryMatch(1, size).cards;
      expect(cards.length, size.pairs * 2);
      for (final card in cards) {
        expect(cards.where((c) => c == card).length, 2);
      }
    }
  });

  test('La pareja da otro turno; el fallo lo pasa', () {
    final match = MemoryMatch(2, MemorySize.small);
    final first = match.cards.first;
    final twin = match.cards.lastIndexOf(first);
    expect(match.flip(0), MemoryFlip.first);
    expect(match.flip(0), MemoryFlip.ignored);
    expect(match.flip(twin), MemoryFlip.pair);
    expect(match.flip(twin), MemoryFlip.ignored);
    expect(match.scores, [1, 0]);
    expect(match.team, CharadesTeam.red);

    final a = match.owners.indexOf(null);
    final b = [
      for (var i = 0; i < 12; i++)
        if (match.owners[i] == null && match.cards[i] != match.cards[a]) i,
    ];
    match.flip(a);
    expect(match.flip(b[0]), MemoryFlip.miss);
    // Con dos a la vista no se voltea una tercera.
    expect(match.flip(b[1]), MemoryFlip.ignored);
    match.hide();
    expect(match.team, CharadesTeam.blue);
    expect(match.moves, 2);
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

  Future<void> findAll(WidgetTester tester) async {
    final all = cards(tester);
    for (var i = 0; i < all.length; i++) {
      final twin = all.lastIndexWhere((c) => c.card == all[i].card);
      if (twin == i) continue;
      await tap(tester, i);
      await tap(tester, twin);
    }
    await tester.pump(MemoryPage.look);
    await tester.pumpAndSettle();
  }

  for (final code in languageNames.keys) {
    final l10n = lookupAppLocalizations(Locale(code));

    testWidgets('$code: cuatro equipos y 15 parejas', (tester) async {
      await open(tester, code, 4, MemorySize.large);
      final all = cards(tester);
      final other = all.indexWhere((c) => c.card != all.first.card);
      await tap(tester, 0);
      await tap(tester, other);
      expect(cards(tester).where((c) => c.shown).length, 2);
      expect(find.text(l10n.memoryTurn(l10n.teamRed)), findsOneWidget);
      await tester.pump(MemoryPage.look);
      expect(cards(tester).where((c) => c.shown), isEmpty);
      expect(find.text(l10n.memoryTurn(l10n.teamBlue)), findsOneWidget);
      await findAll(tester);
      expect(tester.widget<TeamTowers>(find.byType(TeamTowers)).match.scores, [
        0,
        15,
        0,
        0,
      ]);
    });

    testWidgets('$code: a solas, con récord', (tester) async {
      await open(tester, code, 1, MemorySize.small);
      await findAll(tester);
      expect(find.text(l10n.memoryMoves(6)), findsOneWidget);
      expect(find.text(l10n.newRecord), findsOneWidget);
      expect(SavedGame.memoryRecord(6), 6);

      await tester.tap(find.text(l10n.playAgain));
      await tester.pumpAndSettle();
      final all = cards(tester);
      await tap(tester, 0);
      await tap(tester, all.indexWhere((c) => c.card != all.first.card));
      await tester.pump(MemoryPage.look);
      await findAll(tester);
      expect(find.text(l10n.memoryMoves(7)), findsOneWidget);
      expect(find.text(l10n.memoryBest(l10n.memoryMoves(6))), findsOneWidget);
    });
  }
}
