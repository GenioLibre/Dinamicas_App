import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/charades/bell.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/unscramble_page.dart';
import 'package:cartas_cristianas/pages/unscramble_setup_page.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/unscramble/puzzle.dart';
import 'package:cartas_cristianas/unscramble/words.dart';

void main() {
  setUpAll(() async {
    const fonts = {'BricolageDisplay': 'Display', 'Bricolage': 'Medium'};
    for (final MapEntry(key: family, value: file) in fonts.entries) {
      final asset = rootBundle.load(
        'assets/fonts/BricolageGrotesque-$file.ttf',
      );
      await (FontLoader(family)..addFont(asset)).load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SavedGame.init();
    ringBell = () async {};
  });

  Future<void> pump(
    WidgetTester tester,
    Widget page, {
    String code = 'es',
  }) async {
    tester.view.physicalSize = const Size(1080, 1920); // 360 x 640
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(code),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildTheme(),
        home: page,
      ),
    );
    await tester.pump();
  }

  /// Escribe [text] tocando fichas.
  Future<void> spell(WidgetTester tester, String text) async {
    for (final letter in ScrambleWord(text, '', '').letters) {
      final tiles = find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('tile'),
      );
      await tester.tap(
        find.descendant(of: tiles, matching: find.text(letter)).first,
      );
      await tester.pump();
    }
  }

  for (final code in languageNames.keys) {
    test('$code: palabras, pistas y citas completas', () {
      final all = [
        for (final level in ScrambleLevel.values) ...scrambleWords(code, level),
      ];
      expect(all.length, scrambleEntries.length);
      expect(all.map((w) => w.text).toSet().length, all.length);
      // Dos palabras con las mismas letras tendrían dos respuestas.
      expect(
        all.map((w) => (w.letters..sort()).join()).toSet().length,
        all.length,
      );
      for (final word in all) {
        expect(word.letters.join(), matches(RegExp(r'^[A-ZÑ]+$')));
        expect(word.hint, isNotEmpty);
        expect(word.reference, matches(RegExp(r'^.+ \d+:\d+$')));
      }
      for (final level in ScrambleLevel.values) {
        expect(scrambleWords(code, level).length, greaterThanOrEqualTo(20));
      }
    });

    testWidgets('$code: todas las palabras y pistas caben en 360', (
      tester,
    ) async {
      for (final level in ScrambleLevel.values) {
        for (final word in scrambleWords(code, level)) {
          await pump(
            tester,
            UnscramblePage(level: level, deck: ScrambleDeck([word])),
            code: code,
          );
          final l10n = lookupAppLocalizations(Locale(code));
          await tester.tap(find.text('${l10n.hint} (3)'));
          await tester.pump();
          final hint = tester.renderObject<RenderBox>(find.text(word.hint));
          expect(hint.size.height, lessThanOrEqualTo(48), reason: word.hint);
          // Todo a la vista: nadie debe deslizar con el reloj corriendo.
          final scroll = tester.state<ScrollableState>(find.byType(Scrollable));
          expect(scroll.position.maxScrollExtent, 0, reason: word.text);
          await spell(tester, word.text);
          expect(find.text(l10n.wellDone), findsOneWidget, reason: word.text);
          expect(find.text(word.reference), findsOneWidget);
        }
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  test('Nunca sale ordenada, y la ayuda termina resolviéndola', () {
    for (final level in ScrambleLevel.values) {
      for (final word in scrambleWords('es', level)) {
        final puzzle = ScramblePuzzle(word, random: Random(1));
        expect(puzzle.tiles.join(), isNot(puzzle.answer.join()));
        // Llena mal a propósito y mezcla en medio.
        puzzle.place(0);
        puzzle.shuffle();
        while (!puzzle.full) {
          puzzle.place(
            [
              for (var i = 0; i < puzzle.tiles.length; i++) i,
            ].firstWhere((i) => !puzzle.isPlaced(i)),
          );
        }
        for (var i = 0; i < puzzle.answer.length; i++) {
          puzzle.revealLetter();
        }
        expect(puzzle.solved, isTrue, reason: word.text);
        final placed = puzzle.slots.whereType<int>().toSet();
        expect(placed.length, puzzle.answer.length);
      }
    }
  });

  test('No repite palabras hasta agotarlas, ni entre partidas', () {
    final words = scrambleWords('es', ScrambleLevel.expert);
    final first = ScrambleDeck(words);
    final seen = [for (var i = 0; i < 10; i++) first.next().text];
    final second = ScrambleDeck(words);
    while (seen.length < words.length) {
      seen.add(second.next().text);
    }
    expect(seen.toSet().length, words.length);
    // Al agotarse vuelve la que salió hace más tiempo.
    expect(second.next().text, seen.first);
  });

  testWidgets('Se equivoca, corrige, y a los tres fallos ve su pergamino', (
    tester,
  ) async {
    const word = ScrambleWord('Noé', 'Construyó un arca', 'Génesis 6:14');
    await pump(
      tester,
      UnscramblePage(level: ScrambleLevel.easy, deck: ScrambleDeck([word])),
    );
    await spell(tester, 'Oné');
    expect(find.text('Casi. Toca una letra para quitarla.'), findsOneWidget);
    for (final slot in ['slot0', 'slot1', 'slot2']) {
      await tester.tap(find.byKey(ValueKey(slot)));
      await tester.pump();
    }
    await spell(tester, 'Noé');
    expect(find.text('¡Muy bien!'), findsOneWidget);
    expect(SavedGame.scrambleRecord('easy'), 1);

    await tester.tap(find.text('Siguiente palabra'));
    await tester.pump();
    // Un fallo por tiempo y dos por rendirse.
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.text('La palabra era'), findsOneWidget);
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.text('Siguiente palabra'));
      await tester.pump();
      await tester.tap(find.text('No la sé'));
      await tester.pump();
    }
    await tester.tap(find.text('Ver mi pergamino'));
    await tester.pumpAndSettle();
    expect(find.text('¡Nuevo récord!'), findsOneWidget);
    expect(find.text('Génesis 6:14'), findsOneWidget);

    await tester.tap(find.text('Jugar otra vez'));
    await tester.pump();
    expect(find.text('Letra (3)'), findsOneWidget);
    expect(find.text('0 líneas'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Las ayudas se gastan y la pausa esconde las letras', (
    tester,
  ) async {
    const word = ScrambleWord('Melquisedec', 'Rey de Salem', 'Génesis 14:18');
    await pump(
      tester,
      UnscramblePage(level: ScrambleLevel.expert, deck: ScrambleDeck([word])),
    );
    for (var left = 3; left > 0; left--) {
      await tester.tap(find.text('Letra ($left)'));
      await tester.pump();
    }
    await tester.tap(find.text('Letra (0)'));
    await tester.pump();
    expect(find.text('M'), findsOneWidget);

    await tester.tap(find.byTooltip('Pausar'));
    await tester.pump(const Duration(seconds: 60));
    expect(find.text('M'), findsNothing);
    expect(find.text('90'), findsOneWidget);
    await tester.tap(find.text('Seguir'));
    await tester.pump();
    expect(find.text('M'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('El récord sale en la lista de niveles', (tester) async {
    SavedGame.setScrambleRecord('hard', 7);
    for (final code in languageNames.keys) {
      await pump(tester, const UnscrambleSetupPage(), code: code);
      final l10n = lookupAppLocalizations(Locale(code));
      expect(find.textContaining(l10n.record(7)), findsOneWidget);
      expect(find.textContaining(l10n.record(0)), findsNWidgets(3));
    }
  });
}
