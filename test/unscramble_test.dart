import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/unscramble_page.dart';
import 'package:cartas_cristianas/pages/unscramble_setup_page.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/unscramble/puzzle.dart';
import 'package:cartas_cristianas/unscramble/words.dart';
import 'package:cartas_cristianas/widgets/tower.dart';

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
    SharedPreferences.setMockInitialValues({
      'instrucciones.vistas': ['bingo', 'charada', 'descifralo', 'impostor'],
    });
    await SavedGame.init();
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
    for (final letter in ScrambleWord(text, '', {
      ScrambleCategory.name,
    }).letters) {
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
    test('$code: palabras y pistas completas, sin citas', () {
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
        expect(word.hint, isNot(matches(RegExp(r'\d+:\d+'))));
      }
      for (final level in ScrambleLevel.values) {
        expect(scrambleWords(code, level).length, greaterThanOrEqualTo(60));
      }
    });

    testWidgets('$code: todas las palabras y pistas caben en 360', (
      tester,
    ) async {
      for (final level in ScrambleLevel.values) {
        for (final word in scrambleWords(code, level)) {
          await pump(
            tester,
            UnscramblePage(
              showCategory: true,
              seconds: 30,
              level: level,
              deck: ScrambleDeck([word]),
            ),
            code: code,
          );
          final l10n = lookupAppLocalizations(Locale(code));
          final category = word.categories
              .map(l10n.scrambleCategory)
              .join(', ');
          expect(find.text(l10n.categoryIs(category)), findsOneWidget);
          await tester.tap(find.text('${l10n.hint} (3)'));
          await tester.pump();
          final hint = tester.renderObject<RenderBox>(find.text(word.hint));
          expect(hint.size.height, lessThanOrEqualTo(48), reason: word.hint);
          // Todo a la vista: nadie debe deslizar con el reloj corriendo.
          final scroll = tester.state<ScrollableState>(find.byType(Scrollable));
          expect(scroll.position.maxScrollExtent, 0, reason: word.text);
          await spell(tester, word.text);
          expect(find.text(l10n.wellDone), findsOneWidget, reason: word.text);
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

  testWidgets('Sube la torre, pasa tres veces y termina por tiempo', (
    tester,
  ) async {
    const word = ScrambleWord('Noé', 'Construyó un arca', {
      ScrambleCategory.name,
    });
    await pump(
      tester,
      UnscramblePage(
        level: ScrambleLevel.easy,
        seconds: 10,
        deck: ScrambleDeck([word]),
      ),
    );
    await spell(tester, 'Oné');
    expect(find.text('Casi. Toca una letra para quitarla.'), findsOneWidget);
    for (final slot in ['slot0', 'slot1', 'slot2']) {
      await tester.tap(find.byKey(ValueKey(slot)));
      await tester.pump();
    }
    for (var floor = 1; floor <= 6; floor++) {
      await spell(tester, 'Noé');
      await tester.pumpAndSettle();
      expect(find.text('¡Muy bien!'), findsOneWidget);
      expect(SavedGame.scrambleRecord('easy', 10), floor);
      await tester.tap(find.text('Siguiente palabra'));
      await tester.pump();
    }

    // Tres pases; el cuarto ya no se puede, pero el juego sigue.
    const left = ['no quedan vidas', 'queda 1 vida', 'quedan 2 vidas'];
    for (var lives = 2; lives >= 0; lives--) {
      await tester.tap(find.text('No la sé (${lives + 1})'));
      await tester.pump();
      expect(find.text('La palabra era'), findsOneWidget);
      expect(find.text('6 pisos, ${left[lives]}'), findsOneWidget);
      await tester.tap(find.text('Siguiente palabra'));
      await tester.pump();
    }
    await tester.tap(find.text('No la sé (0)'));
    await tester.pump();
    expect(find.text('La palabra era'), findsNothing);

    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.textContaining('¡Se acabó el tiempo!'), findsOneWidget);
    expect(find.text('Siguiente palabra'), findsNothing);
    await tester.tap(find.text('Ver mi torre'));
    await tester.pumpAndSettle();
    expect(find.text('¡Nuevo récord!'), findsOneWidget);
    expect(tester.widget<Tower>(find.byType(Tower)).floors, 6);
    expect(find.text('Noé'), findsNothing); // La torre no lleva palabras.
    // Cada tiempo tiene su propio récord.
    expect(SavedGame.scrambleRecord('easy', 30), 0);

    await tester.tap(find.text('Jugar otra vez'));
    await tester.pump();
    expect(find.text('Letra (3)'), findsOneWidget);
    expect(find.text('0 pisos'), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNWidgets(3));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Una torre de 50 pisos se ve completa', (tester) async {
    const word = ScrambleWord('Noé', 'Construyó un arca', {
      ScrambleCategory.name,
    });
    await pump(
      tester,
      UnscramblePage(
        level: ScrambleLevel.easy,
        seconds: 50,
        deck: ScrambleDeck([word]),
      ),
    );
    for (var floor = 1; floor <= 50; floor++) {
      await spell(tester, 'Noé');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Siguiente palabra'));
      await tester.pump();
    }
    for (var i = 0; i < 50; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.text('50 pisos'), findsOneWidget);
    await tester.tap(find.text('Ver mi torre'));
    await tester.pumpAndSettle();
    expect(find.text('50 pisos. Récord: 50 pisos'), findsOneWidget);
    final tower = tester.getRect(find.byType(Tower));
    expect(tower.top, greaterThan(56));
    expect(tower.bottom, lessThan(640 - 80));
  });

  testWidgets('La categoría solo sale con la casilla, y se recuerda', (
    tester,
  ) async {
    await pump(tester, const UnscrambleSetupPage());
    Future<void> play() async {
      await tester.scrollUntilVisible(
        find.text('Fácil'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fácil'));
      await tester.pumpAndSettle();
    }

    await play();
    expect(find.textContaining('Categoría: '), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Mostrar categoría'),
      -100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mostrar categoría'));
    await tester.pumpAndSettle();
    expect(SavedGame.scrambleCategory, isTrue);
    await play();
    expect(find.textContaining('Categoría: '), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  test('Una palabra puede estar en varias categorías', () {
    Set<String> texts(ScrambleCategory category) => {
      for (final level in ScrambleLevel.values)
        for (final word in scrambleWords('es', level, categories: [category]))
          word.text,
    };
    for (final word in ['Josué', 'Ester', 'Daniel', 'Oseas', 'Filemón']) {
      expect(texts(ScrambleCategory.name), contains(word));
      expect(texts(ScrambleCategory.book), contains(word));
    }
    expect(texts(ScrambleCategory.animal), containsAll(['León', 'Oveja']));
    expect(texts(ScrambleCategory.parable), containsAll(['Oveja', 'Perla']));
    // Dos categorías a la vez no repiten la palabra.
    final both = scrambleWords(
      'es',
      ScrambleLevel.easy,
      categories: [ScrambleCategory.name, ScrambleCategory.book],
    ).map((word) => word.text);
    expect(both.toSet().length, both.length);
    for (final category in ScrambleCategory.values) {
      expect(texts(category).length, greaterThanOrEqualTo(15));
    }
  });

  testWidgets('Se eligen categorías, y un nivel sin palabras se apaga', (
    tester,
  ) async {
    await pump(tester, const UnscrambleSetupPage());
    final list = find.byType(Scrollable).first;
    Future<void> tapOn(Finder what) async {
      await tester.ensureVisible(what);
      await tester.pumpAndSettle();
      await tester.tap(what);
      await tester.pumpAndSettle();
    }

    expect(find.text('13 de 13 marcadas'), findsOneWidget);
    await tapOn(find.text('Categorías'));
    await tapOn(find.text('Quitar todas'));
    await tapOn(find.widgetWithText(FilterChip, 'Animal'));
    expect(find.text('1 de 13 marcadas'), findsOneWidget);
    expect(SavedGame.skippedCategories.length, 12);

    ListTile level(String name) =>
        tester.widget(find.widgetWithText(ListTile, name));
    await tester.scrollUntilVisible(
      find.text('Experto'),
      150,
      scrollable: list,
    );
    expect(level('Experto').enabled, isFalse);
    expect(
      find.textContaining('Marca más categorías para este nivel'),
      findsOneWidget,
    );
    expect(level('Medio').enabled, isTrue);
    await tapOn(find.text('Medio'));
    final game = tester.widget<UnscramblePage>(find.byType(UnscramblePage));
    for (var i = 0; i < 15; i++) {
      expect(game.deck.next().categories, contains(ScrambleCategory.animal));
    }

    // Al volver a abrir se recuerda.
    await pump(tester, const UnscrambleSetupPage());
    expect(find.text('1 de 13 marcadas'), findsOneWidget);
  });

  testWidgets('El tiempo termina el juego aunque queden vidas', (tester) async {
    const word = ScrambleWord('Noé', 'Construyó un arca', {
      ScrambleCategory.name,
    });
    await pump(
      tester,
      UnscramblePage(
        level: ScrambleLevel.easy,
        seconds: 20,
        deck: ScrambleDeck([word]),
      ),
    );
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.tap(find.text('Ver mi torre'));
    await tester.pumpAndSettle();
    expect(
      find.text('Esta vez no hubo pisos. ¡Prueba otra vez!'),
      findsOneWidget,
    );
  });

  testWidgets('Las ayudas se gastan y la pausa esconde las letras', (
    tester,
  ) async {
    const word = ScrambleWord('Melquisedec', 'Rey de Salem', {
      ScrambleCategory.name,
    });
    await pump(
      tester,
      UnscramblePage(
        seconds: 30,
        level: ScrambleLevel.expert,
        deck: ScrambleDeck([word]),
      ),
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
    expect(find.text('30'), findsOneWidget);
    await tester.tap(find.text('Seguir'));
    await tester.pump();
    expect(find.text('M'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Se elige el tiempo, y cada uno muestra su récord', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'descifralo.record.hard': 7,
      'instrucciones.vistas': ['descifralo'],
    });
    await SavedGame.init();
    SavedGame.setScrambleRecord('hard', 60, 2);
    for (final code in languageNames.keys) {
      await pump(tester, const UnscrambleSetupPage(), code: code);
      final l10n = lookupAppLocalizations(Locale(code));
      final list = find.byType(Scrollable).first;
      Future<void> seek(Finder what, double step) =>
          tester.scrollUntilVisible(what, step, scrollable: list);
      // El récord de antes se conserva en 30 segundos.
      await seek(find.textContaining(l10n.record(7)), 100);
      await seek(find.text('60 s'), -100);
      expect(find.text('90 s'), findsOneWidget);
      await tester.ensureVisible(find.text('60 s'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('60 s'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(l10n.easy));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.easy));
      await tester.pumpAndSettle();
      expect(find.text('60'), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.leave));
      await tester.pumpAndSettle();
      await seek(find.textContaining(l10n.record(2)), 100);
    }
  });
}
