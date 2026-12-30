import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/impostor/game.dart';
import 'package:cartas_cristianas/impostor/known_words.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/impostor_page.dart';
import 'package:cartas_cristianas/pages/impostor_setup_page.dart';
import 'package:cartas_cristianas/sounds.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/unscramble/puzzle.dart';

const jonah = (key: 'Jonás', text: 'Jonás', category: ScrambleCategory.name);
const names = ['Ana', 'Luis', 'Marcos', 'Sara', 'Eli', 'Noa'];

void main() {
  final played = <Sound>[];

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'instrucciones.vistas': ['bingo', 'charada', 'descifralo', 'impostor'],
    });
    await SavedGame.init();
    played.clear();
    playSound = played.add;
  });

  test('Las palabras conocidas existen y alcanzan en cada categoría', () {
    final all = secretWords('es', ScrambleCategory.values);
    expect({for (final word in all) word.key}, knownWords);
    for (final category in ScrambleCategory.values) {
      final count = secretWords('es', [category]).length;
      expect(count, greaterThanOrEqualTo(8), reason: category.name);
    }
  });

  test('La palabra no se repite hasta agotarse', () {
    final words = secretWords('es', [ScrambleCategory.food]);
    final seen = {for (final _ in words) pickSecret(words).key};
    expect(seen.length, words.length);
    expect(pickSecret(words).key, isIn(seen));
  });

  test('Reparto: impostores al azar y el orden cubre a todos', () {
    final chosen = <int>{};
    for (var seed = 0; seed < 100; seed++) {
      final game = ImpostorGame(
        players: 6,
        impostorCount: 2,
        random: Random(seed),
      );
      expect(game.impostors.length, 2);
      chosen.addAll(game.impostors);
      expect(game.order.first, game.starter);
      expect(game.order.toSet(), {0, 1, 2, 3, 4, 5});
      expect(game.survived, isFalse);
    }
    expect(chosen.length, 6);
  });

  test('El impostor gana al quedar dos; el grupo, al sacarlo', () {
    var game = ImpostorGame(players: 4);
    final innocents = [
      for (var i = 0; i < 4; i++)
        if (!game.impostors.contains(i)) i,
    ];
    game.eliminate(innocents[0]);
    expect(game.survived, isFalse);
    game.nextRound();
    expect(game.order, isNot(contains(innocents[0])));
    game.eliminate(innocents[1]);
    expect(game.survived, isTrue);
    expect(game.impostorsWin, isTrue);

    game = ImpostorGame(players: 4);
    game.eliminate(game.impostors.first);
    expect(game.allCaught, isTrue);
    expect(game.impostorsWin, isFalse);
    game.guessed = true;
    expect(game.impostorsWin, isTrue);
  });

  test('Con dos impostores hay que sacar a los dos', () {
    final game = ImpostorGame(players: 6, impostorCount: 2);
    game.eliminate(game.impostors.first);
    expect(game.allCaught, isFalse);
    expect(game.survived, isFalse);
    game.eliminate(game.impostors.last);
    expect(game.allCaught, isTrue);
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

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<ImpostorGame> deal(
    WidgetTester tester, {
    int players = 4,
    int impostors = 1,
    bool hint = true,
  }) async {
    final game = ImpostorGame(players: players, impostorCount: impostors);
    await pump(
      tester,
      ImpostorPage(
        names: names.take(players).toList(),
        impostorCount: impostors,
        minutes: 1,
        showHint: hint,
        words: const [jonah],
        game: game,
      ),
    );
    return game;
  }

  Future<void> showAll(WidgetTester tester, ImpostorGame game) async {
    for (var i = 0; i < game.players; i++) {
      expect(find.text(names[i]), findsOneWidget);
      expect(find.text('Jonás'), findsNothing);
      await tap(tester, 'Ver mi palabra');
      final impostor = game.impostors.contains(i);
      expect(find.text('Jonás'), impostor ? findsNothing : findsOneWidget);
      expect(
        find.text('Eres el impostor'),
        impostor ? findsOneWidget : findsNothing,
      );
      await tap(tester, 'Ya la vi, esconder');
    }
  }

  Future<void> vote(WidgetTester tester, int player) async {
    await tester.tap(find.text('Ya dieron sus pistas'));
    await tester.pump();
    await tester.tap(find.text('Votar'));
    await tester.pumpAndSettle();
    await tap(tester, names[player]);
    await tester.tap(find.text('Eliminar a ${names[player]}'));
    await tester.pump();
    // Todavía no se sabe.
    expect(find.text('No era el impostor'), findsNothing);
    expect(find.text('¡Era el impostor!'), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  testWidgets('El impostor llega al final y gana', (tester) async {
    final game = await deal(tester);
    await showAll(tester, game);
    final innocents = game.alive.where((p) => !game.impostors.contains(p));
    final [first, second, _] = innocents.toList();
    await vote(tester, first);
    expect(find.text('No era el impostor'), findsOneWidget);
    expect(find.text('Quedan 3 jugadores'), findsOneWidget);
    expect(played, [Sound.wrong]);
    await tap(tester, 'Siguiente ronda');
    expect(find.text('Ronda 2'), findsOneWidget);
    expect(find.text(names[first]), findsNothing);
    await vote(tester, second);
    await tap(tester, 'Ver quién ganó');
    expect(find.text('¡Gana el impostor!'), findsOneWidget);
    expect(find.text(names[game.impostors.first]), findsOneWidget);
    expect(find.text('Jonás'), findsOneWidget);
    expect(played.last, Sound.win);
    await tap(tester, 'Jugar otra vez');
    expect(find.text('1 / 4'), findsOneWidget);
  });

  for (final guessed in [true, false]) {
    testWidgets('Descubierto, ${guessed ? 'acierta' : 'no acierta'}', (
      tester,
    ) async {
      final game = await deal(tester);
      await showAll(tester, game);
      await vote(tester, game.impostors.first);
      expect(find.text('¡Era el impostor!'), findsOneWidget);
      expect(played, [Sound.achievement]);
      await tap(tester, 'Última oportunidad');
      await tap(tester, guessed ? 'Acertó' : 'No acertó');
      expect(
        find.text(guessed ? '¡Gana el impostor!' : '¡Gana el grupo!'),
        findsOneWidget,
      );
    });
  }

  testWidgets('Dos impostores se conocen, y la pista se puede quitar', (
    tester,
  ) async {
    final game = await deal(tester, players: 6, impostors: 2, hint: false);
    for (var i = 0; i < 6; i++) {
      await tap(tester, 'Ver mi palabra');
      if (game.impostors.contains(i)) {
        final other = game.impostors.firstWhere((p) => p != i);
        expect(
          find.text('El otro impostor es ${names[other]}'),
          findsOneWidget,
        );
        expect(find.textContaining('Categoría'), findsNothing);
      }
      await tap(tester, 'Ya la vi, esconder');
    }
  });

  testWidgets('Al acabarse el tiempo se vota; un empate no saca a nadie', (
    tester,
  ) async {
    final game = await deal(tester);
    await showAll(tester, game);
    await tester.tap(find.text('Ya dieron sus pistas'));
    await tester.pump();
    expect(find.text('1:00'), findsOneWidget);
    await tester.tap(find.byTooltip('Pausar'));
    await tester.pump(const Duration(seconds: 9));
    expect(find.text('1:00'), findsOneWidget);
    await tester.tap(find.byTooltip('Seguir'));
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pumpAndSettle();
    expect(find.text('¿A quién eliminan?'), findsOneWidget);
    expect(played.last, Sound.timeUp);
    await tap(tester, 'Empate: nadie sale');
    expect(find.text('Ronda 2'), findsOneWidget);
    expect(game.alive.length, 4);
  });

  testWidgets('Un doble toque no muestra la palabra del siguiente', (
    tester,
  ) async {
    await deal(tester);
    await tap(tester, 'Ver mi palabra');
    await tester.tap(find.text('Ya la vi, esconder'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Ver mi palabra'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('2 / 4'), findsOneWidget);
    expect(find.text('Ver mi palabra'), findsOneWidget);
  });

  testWidgets('Si la app pasa a segundo plano, la palabra se esconde', (
    tester,
  ) async {
    await deal(tester);
    await tap(tester, 'Ver mi palabra');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('Ver mi palabra'), findsOneWidget);
  });

  testWidgets('Preparación: jugadores, nombres y dos impostores', (
    tester,
  ) async {
    await pump(tester, const ImpostorSetupPage());
    expect(find.byType(TextField), findsNWidgets(4));
    expect(find.textContaining('hacen falta 6'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Ana');
    await tap(tester, 'Agregar jugador');
    await tap(tester, 'Agregar jugador');
    expect(find.textContaining('hacen falta 6'), findsNothing);
    await tester.ensureVisible(find.text('2'));
    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Quitar jugador').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Quitar jugador').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('hacen falta 6'), findsOneWidget);
    await tap(tester, 'Empezar');
    final page = tester.widget<ImpostorPage>(find.byType(ImpostorPage));
    expect(page.names, ['Ana', for (var i = 2; i <= 5; i++) 'Jugador $i']);
    expect(page.impostorCount, 1);
    expect(SavedGame.playerNames, ['Ana', '', '', '', '']);
  });
}
