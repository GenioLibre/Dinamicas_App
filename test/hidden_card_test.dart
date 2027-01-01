import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/charades/match.dart';
import 'package:cartas_cristianas/hidden_card/match.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/models/card.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/hidden_page.dart';
import 'package:cartas_cristianas/sounds.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/hidden_picture.dart';
import 'package:cartas_cristianas/widgets/team_towers.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SavedGame.init();
    playSound = (_) {};
  });

  test('No repite cartas hasta que salen todas, ni entre partidas', () {
    final random = Random(1);
    final seen = <int>[];
    for (var i = 0; i < 6; i++) {
      final match = HiddenMatch(2, HiddenLevel.hard, random: random);
      final numbers = [for (final round in match.rounds) round.card.number];
      expect(numbers.toSet().length, HiddenMatch.cards);
      seen.addAll(numbers);
    }
    // La sexta partida toma las 9 que faltaban y una ya vista.
    expect(seen.take(59).toSet().length, bingoCards.length);
  });

  test('Cada nivel altera la imagen a su manera', () {
    final easy = HiddenMatch(2, HiddenLevel.easy).rounds;
    for (final round in easy) {
      expect(round.effect, HiddenEffect.none);
      expect(round.upsideDown, isFalse);
      expect(round.options.toSet().length, 4);
      expect(round.options, contains(round.card));
    }
    final medium = HiddenMatch(2, HiddenLevel.medium).rounds;
    for (final round in medium) {
      // Un solo cambio por carta.
      expect(round.effect == HiddenEffect.none, round.upsideDown);
      expect(round.options, isEmpty);
      expect(round.order.toSet().length, HiddenRound.tiles);
    }
    final hard = HiddenMatch(2, HiddenLevel.hard).rounds;
    expect(hard.map((r) => r.effect), isNot(contains(HiddenEffect.none)));
    expect(
      hard.map((r) => r.effect).toSet().length,
      HiddenEffect.values.length - 1,
    );
    expect(hard.where((r) => r.upsideDown).length, inInclusiveRange(4, 6));
  });

  test('Puntos: de 5 a 1, y uno para cada rival si fallan', () {
    expect(
      [for (var i = 1; i <= HiddenRound.tiles; i++) HiddenRound.pointsFor(i)],
      [
        for (final points in [5, 4, 3, 2])
          for (var i = points == 5 ? 1 : 0; i < 6; i++) points,
        1,
      ],
    );
    final match = HiddenMatch(3, HiddenLevel.medium)
      ..judge(CharadesTeam.red, right: true, points: 4)
      ..judge(CharadesTeam.blue, right: false, points: 5);
    expect(match.scores, [5, 0, 1]);
    expect(match.winners, [CharadesTeam.red]);
  });

  for (final code in languageNames.keys) {
    final l10n = lookupAppLocalizations(Locale(code));

    Future<void> open(WidgetTester tester, HiddenLevel level, int teams) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: buildTheme(),
          home: HiddenPage(teamCount: teams, level: level),
        ),
      );
      // Tapada hasta que el grupo está listo.
      await tester.pump(const Duration(seconds: 30));
      expect(find.text(l10n.points(5)), findsOneWidget);
      await tester.tap(find.text(l10n.start));
      await tester.pump();
    }

    HiddenRound round(WidgetTester tester) =>
        tester.widget<HiddenPicture>(find.byType(HiddenPicture)).round;

    testWidgets('$code: Fácil, con fallo y acierto', (tester) async {
      await open(tester, HiddenLevel.easy, 2);
      for (var s = 0; s < 5; s++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(find.text(l10n.points(4)), findsOneWidget);

      await tester.tap(find.text(l10n.teamRed));
      await tester.pump();
      final right = l10n.cardName(round(tester).card);
      final wrong = l10n.cardName(
        round(tester).options.firstWhere((c) => c != round(tester).card),
      );
      // Un toque tardío de otro equipo no elige nada.
      await tester.tap(find.text(wrong));
      await tester.pump(HiddenPage.lateTap);
      expect(find.text(wrong), findsOneWidget);
      await tester.tap(find.text(wrong));
      await tester.pump();
      // El rojo quedó fuera; el azul acierta.
      await tester.tap(find.text(l10n.teamRed));
      await tester.pump();
      expect(find.text(right), findsNothing);
      await tester.tap(find.text(l10n.teamBlue));
      await tester.pump(HiddenPage.lateTap);
      await tester.tap(find.text(right));
      await tester.pumpAndSettle();
      expect(find.text('${l10n.teamBlue}: +${l10n.points(4)}'), findsOneWidget);
      expect(find.text(right), findsOneWidget);
    });

    testWidgets('$code: Difícil, partida completa con cuatro equipos', (
      tester,
    ) async {
      await open(tester, HiddenLevel.hard, 4);
      for (var i = 1; i <= HiddenMatch.cards; i++) {
        expect(find.text(l10n.cardCount(i, 10)), findsOneWidget);
        if (i.isEven) {
          // Nadie responde hasta que se abre todo.
          expect(find.text(l10n.nobodyKnows), findsNothing);
          for (var s = 0; s < 40; s++) {
            await tester.pump(const Duration(seconds: 1));
          }
          await tester.tap(find.text(l10n.nobodyKnows));
          await tester.pumpAndSettle();
          expect(find.text(l10n.nobodyScored), findsOneWidget);
        } else {
          await tester.tap(find.text(l10n.teamGreen));
          if (i == 1) {
            // Sin tocar nada, se acaba el tiempo y se ve la carta.
            for (var s = 0; s <= HiddenPage.answerSeconds; s++) {
              await tester.pump(const Duration(seconds: 1));
            }
          } else {
            await tester.pump(HiddenPage.lateTap);
            await tester.tap(find.text(l10n.seeCard));
          }
          await tester.pumpAndSettle();
          expect(find.text(l10n.teamGuessed(l10n.teamGreen)), findsOneWidget);
          await tester.tap(
            find.text(i == 1 ? l10n.guessWrong : l10n.guessRight),
          );
          await tester.pumpAndSettle();
        }
        await tester.tap(find.text(i == 10 ? l10n.seeResult : l10n.nextCard));
        await tester.pump();
      }
      await tester.pumpAndSettle();
      expect(tester.widget<TeamTowers>(find.byType(TeamTowers)).match.scores, [
        1,
        1,
        1,
        20,
      ]);
      await tester.tap(find.text(l10n.playAgain));
      await tester.pumpAndSettle();
      expect(find.text(l10n.start), findsOneWidget);
    });
  }

  testWidgets('La pausa tapa la carta', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('es'));
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HiddenPage(teamCount: 2, level: HiddenLevel.easy),
      ),
    );
    int opened() =>
        tester.widget<HiddenPicture>(find.byType(HiddenPicture)).opened;
    await tester.tap(find.text(l10n.start));
    await tester.pump(const Duration(seconds: 1));
    expect(opened(), 2);
    await tester.tap(find.byTooltip(l10n.pause));
    await tester.pump(const Duration(seconds: 20));
    expect(opened(), 0);
    await tester.tap(find.text(l10n.resume));
    await tester.pump();
    expect(opened(), 2);
  });
}
