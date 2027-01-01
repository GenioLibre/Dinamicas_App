import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/charades/match.dart';
import 'package:cartas_cristianas/charades/words.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/sounds.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/team_towers.dart';
import 'package:cartas_cristianas/widgets/tower.dart';

List<String> get _allWords => [
  for (final category in charadesCategories) ...[
    ...category.easy,
    ...category.hard,
  ],
];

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

  test('Hay 560 palabras, tantas fáciles como difíciles, sin repetir', () {
    for (final category in charadesCategories) {
      expect(category.easy.length, greaterThanOrEqualTo(35));
      expect(
        category.hard.length,
        category.easy.length,
        reason: category.title,
      );
    }
    expect(_allWords.map((w) => w.toLowerCase()).toSet().length, 560);
  });

  test(
    'El mazo respeta categoría y dificultad, y no repite hasta agotarse',
    () {
      final category = charadesCategories.first;
      final first = WordDeck([category], CharadesLevel.easy);
      final half = {for (var i = 0; i < 20; i++) first.next()};
      // Otra partida sigue con las que faltan.
      final second = WordDeck([category], CharadesLevel.easy);
      final rest = {
        for (var i = 20; i < category.easy.length; i++) second.next(),
      };
      expect({...half, ...rest}, category.easy.toSet());
      // Agotadas, vuelve a empezar.
      expect(category.easy, contains(second.next()));
      expect(SavedGame.usedWords.length, 1);
    },
  );

  test('Al agotarse, no vuelve enseguida una palabra reciente', () {
    for (var seed = 0; seed < 50; seed++) {
      SavedGame.usedWords = {};
      final deck = WordDeck(
        [charadesCategories.first],
        CharadesLevel.easy,
        random: Random(seed),
      );
      final words = [for (var i = 0; i < 150; i++) deck.next()];
      for (var i = 0; i < words.length; i++) {
        final next = words.skip(i + 1).take(9);
        expect(next, isNot(contains(words[i])), reason: 'semilla $seed');
      }
      expect(words.take(50).toSet().length, 50);
    }
  });

  test('Dos palabras parecidas no salen seguidas', () {
    const pairs = [
      ('Zaqueo', 'Zaqueo sube al árbol'),
      ('Moisés', 'Moisés en la canasta'),
      ('Noé', 'El arca de Noé'),
      ('Goliat', 'David y Goliat'),
    ];
    for (var seed = 0; seed < 50; seed++) {
      SavedGame.usedWords = {};
      final deck = WordDeck(
        charadesCategories,
        CharadesLevel.easy,
        random: Random(seed),
      );
      final words = [for (var i = 0; i < 280; i++) deck.next()];
      expect(words.toSet().length, 280);
      for (final (a, b) in pairs) {
        final gap = (words.indexOf(a) - words.indexOf(b)).abs();
        expect(gap, greaterThan(5), reason: '$a / $b, semilla $seed');
      }
    }
  });

  test('Los turnos rotan tres rondas y el marcador decide', () {
    final match = CharadesMatch(2);
    for (var turn = 0; turn < 6; turn++) {
      expect(match.round, turn ~/ 2 + 1);
      expect(match.team, CharadesTeam.values[turn % 2]);
      expect(match.lastTurn, turn == 5);
      match.finishTurn([
        TurnWord('a', guessed: true),
        TurnWord('b', guessed: turn == 1),
      ]);
    }
    expect(match.finished, isTrue);
    expect(match.scores, [3, 4]);
    expect(match.winners, [CharadesTeam.blue]);
  });

  test('Mismo puntaje es empate', () {
    final match = CharadesMatch(3);
    expect(match.winners.length, 3);
  });

  Future<void> openGame(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.scrollUntilVisible(find.text('Charada'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Charada'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();
  }

  Future<void> runOut(WidgetTester tester) async {
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pumpAndSettle();
  }

  testWidgets('Una partida completa, de principio a fin', (tester) async {
    await openGame(tester);
    for (var turn = 0; turn < 6; turn++) {
      expect(find.text('Ronda ${turn ~/ 2 + 1} de 3'), findsOneWidget);
      await tester.tap(find.text('Empezar turno'));
      await tester.pump();
      if (turn.isEven) {
        await tester.tap(find.text('Adivinaron'));
        await tester.pump();
      }
      await tester.tap(find.text('Pasar'));
      await runOut(tester);
      expect(find.text(turn.isEven ? '1 punto' : '0 puntos'), findsOneWidget);
      await tester.tap(
        find.text(turn == 5 ? 'Ver resultado' : 'Siguiente equipo'),
      );
      await tester.pumpAndSettle();
    }
    expect(played.where((sound) => sound == Sound.timeUp).length, 6);
    expect(played.where((sound) => sound == Sound.correct).length, 3);
    expect(played.last, Sound.win);
    expect(find.text('¡Gana el\nEquipo Rojo!'), findsOneWidget);
    final towers = tester.widgetList<Tower>(find.byType(Tower));
    expect(towers.map((tower) => tower.floors), [3, 0]);

    await tester.tap(find.text('Jugar otra vez'));
    await tester.pumpAndSettle();
    expect(find.text('Ronda 1 de 3'), findsOneWidget);
  });

  testWidgets('Se corrige una palabra al revisar el turno', (tester) async {
    await openGame(tester);
    await tester.tap(find.text('Empezar turno'));
    await tester.pump();
    await runOut(tester);
    expect(find.text('0 puntos'), findsOneWidget);
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    expect(find.text('1 punto'), findsOneWidget);
  });

  testWidgets('La pausa detiene el reloj y esconde la palabra', (tester) async {
    await openGame(tester);
    await tester.tap(find.text('Empezar turno'));
    await tester.pump(const Duration(seconds: 5));
    final word = SavedGame.usedWords.single;
    expect(find.text(word), findsOneWidget);

    await tester.tap(find.byTooltip('Pausar'));
    await tester.pump(const Duration(seconds: 90));
    expect(find.text('55'), findsOneWidget);
    expect(find.text(word), findsNothing);

    await tester.tap(find.text('Seguir'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('54'), findsOneWidget);
    expect(find.text(word), findsOneWidget);
  });

  testWidgets('Fin de la partida da el resumen antes de tiempo', (
    tester,
  ) async {
    await openGame(tester);
    final end = find.widgetWithText(OutlinedButton, 'Fin de la partida');
    expect(tester.widget<OutlinedButton>(end).onPressed, isNull);
    expect(
      tester.getTopLeft(end).dy,
      greaterThan(tester.getBottomLeft(find.text('Empezar turno')).dy),
    );

    await tester.tap(find.text('Empezar turno'));
    await tester.pump();
    await tester.tap(find.text('Adivinaron'));
    await tester.pump();
    await runOut(tester);
    await tester.tap(find.text('Siguiente equipo'));
    await tester.pumpAndSettle();

    // Falta el turno del otro equipo: avisa, y se puede cancelar.
    await tester.tap(end);
    await tester.pumpAndSettle();
    expect(find.textContaining('no todos los equipos'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Empezar turno'), findsOneWidget);

    await tester.tap(end);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Terminar'));
    await tester.pumpAndSettle();
    expect(find.text('¡Gana el\nEquipo Rojo!'), findsOneWidget);
    expect(find.byIcon(Icons.emoji_events), findsOneWidget);

    await tester.tap(find.text('Jugar otra vez'));
    await tester.pumpAndSettle();
    expect(find.text('Ronda 1 de 3'), findsOneWidget);
    expect(tester.widget<OutlinedButton>(end).onPressed, isNull);
  });

  testWidgets('Las torres caben y comparten escala', (tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    for (final scores in [
      [0, 0],
      [1, 2],
      [50, 25],
      [12, 9, 12, 0],
    ]) {
      for (final code in languageNames.keys) {
        final match = CharadesMatch(scores.length);
        for (final score in scores) {
          match.finishTurn([
            for (var i = 0; i < score; i++) TurnWord('$i', guessed: true),
          ]);
        }
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(code),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: buildTheme(),
            home: Scaffold(
              body: SizedBox(height: 380, child: TeamTowers(match: match)),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final rects = [
          for (var i = 0; i < scores.length; i++)
            tester.getRect(find.byType(Tower).at(i)),
        ];
        final scale = rects.first.width / Tower.width;
        for (final (i, rect) in rects.indexed) {
          expect(rect.top, greaterThanOrEqualTo(0));
          expect(rect.bottom, closeTo(rects.first.bottom, 0.1));
          expect(rect.height, closeTo(Tower.heightOf(scores[i]) * scale, 0.1));
        }
      }
    }
  });

  testWidgets('El turno puede ser de 1, 3 o 5 minutos', (tester) async {
    await openGame(tester);
    await tester.tap(find.byTooltip('Atrás'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();
    expect(find.text('1 min'), findsOneWidget);
    expect(find.text('3 min'), findsOneWidget);
    await tester.tap(find.text('5 min'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar turno'));
    await tester.pump();
    expect(find.text('5:00'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('4:59'), findsOneWidget);
    for (var i = 0; i < 240; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.text('59'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Los pases se pueden limitar por turno', (tester) async {
    await openGame(tester);
    await tester.tap(find.byTooltip('Atrás'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();
    expect(find.text('Pases por turno'), findsNothing);
    await tester.tap(find.text('Limitar los pases'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Menos'));
    await tester.tap(find.byTooltip('Menos'));
    await tester.pumpAndSettle();
    expect(find.text('Pases por turno'), findsOneWidget);
    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();

    for (var turn = 0; turn < 2; turn++) {
      await tester.tap(find.text('Empezar turno'));
      await tester.pump();
      await tester.tap(find.text('Pasar (2)'));
      await tester.pump();
      // Adivinar no gasta pases.
      await tester.tap(find.text('Adivinaron'));
      await tester.pump();
      await tester.tap(find.text('Pasar (1)'));
      await tester.pump();
      final skip = find.widgetWithText(FilledButton, 'Pasar (0)');
      expect(tester.widget<FilledButton>(skip).onPressed, isNull);
      await runOut(tester);
      await tester.tap(find.text('Siguiente equipo'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Salir a medias pide confirmación', (tester) async {
    await openGame(tester);
    await tester.tap(find.byTooltip('Atrás'));
    await tester.pumpAndSettle();
    expect(find.text('¿Salir?'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Empezar turno'), findsOneWidget);
  });

  testWidgets('Sin categorías no se puede empezar', (tester) async {
    await openGame(tester);
    await tester.tap(find.byTooltip('Atrás'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();
    for (final category in charadesCategories) {
      await tester.ensureVisible(find.text(category.title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(category.title));
      await tester.pumpAndSettle();
    }
    final button = find.widgetWithText(FilledButton, 'Elige una categoría');
    expect(tester.widget<FilledButton>(button).onPressed, isNull);
  });
}
