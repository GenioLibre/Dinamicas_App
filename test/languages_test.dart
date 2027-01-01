import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/charades/match.dart';
import 'package:cartas_cristianas/charades/words.dart';
import 'package:cartas_cristianas/l10n/card_names.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/card.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/charades_page.dart';
import 'package:cartas_cristianas/printing/printables.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/loteria_card.dart';

void main() {
  setUpAll(() async {
    const fonts = {
      'BricolageCondensed': 'CondensedBold',
      'BricolageDisplay': 'Display',
      'Bricolage': 'Medium',
    };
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
    appLanguage.value = null;
  });

  void phone(WidgetTester tester) {
    tester.view.physicalSize = const Size(1080, 1920); // 360 x 640
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
  }

  test('Los idiomas del menú son los que la app admite', () {
    final supported = AppLocalizations.supportedLocales.map(
      (l) => l.languageCode,
    );
    expect(supported.toSet(), languageNames.keys.toSet());
    expect(supported.first, 'es');
  });

  test('Ningún idioma tiene textos de menos', () {
    Set<String> keys(String code) {
      final json = jsonDecode(
        File('lib/l10n/app_$code.arb').readAsStringSync(),
      );
      return {...(json as Map<String, dynamic>).keys.where((k) => k[0] != '@')};
    }

    for (final code in languageNames.keys) {
      expect(keys(code), keys('es'), reason: code);
    }
  });

  for (final code in languageNames.keys) {
    final l10n = lookupAppLocalizations(Locale(code));

    test('$code: 59 cartas y 560 palabras sin repetir', () {
      expect(bingoCards.map(l10n.cardName).toSet().length, bingoCards.length);
      if (code != 'es') {
        expect(cardNames[code]!.keys.toSet(), {
          for (final c in bingoCards) c.number,
        });
      }
      final words = <String>{};
      for (final (i, category) in l10n.charadesCategories.indexed) {
        // Igual de largas que en español.
        final spanish = charadesCategories[i];
        expect(category.easy.length, spanish.easy.length);
        expect(category.hard.length, spanish.hard.length);
        words.addAll(
          [...category.easy, ...category.hard].map((w) => w.toLowerCase()),
        );
      }
      expect(l10n.charadesCategories.length, 6);
      expect(words.length, 560);
    });

    testWidgets(
      '$code: los nombres caben en el tablero de un teléfono de 360',
      (tester) async {
        final tooLong = <String>[];
        for (final card in bingoCards) {
          await tester.pumpWidget(
            MaterialApp(
              locale: Locale(code),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: buildTheme(),
              home: Center(
                child: SizedBox(
                  width: 76,
                  height: 118,
                  child: LoteriaCard(card: card),
                ),
              ),
            ),
          );
          await tester.pump();
          final name = l10n.cardName(card);
          final text = tester.renderObject<RenderParagraph>(find.text(name));
          if (text.didExceedMaxLines) tooLong.add(name);
        }
        expect(tooLong, isEmpty);
      },
    );

    testWidgets('$code: los nombres caben en el tablero de 3x3', (
      tester,
    ) async {
      final tooLong = <String>[];
      for (final card in bingoCards) {
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(code),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: buildTheme(),
            home: Center(
              child: SizedBox(
                width: 104,
                height: 150,
                child: LoteriaCard(card: card, nameSize: 17),
              ),
            ),
          ),
        );
        await tester.pump();
        final name = l10n.cardName(card);
        final text = tester.renderObject<RenderParagraph>(find.text(name));
        if (text.didExceedMaxLines) tooLong.add(name);
      }
      expect(tooLong, isEmpty);
    });

    testWidgets('$code: todas las pantallas caben en un teléfono pequeño', (
      tester,
    ) async {
      phone(tester);
      appLanguage.value = code;
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      Future<void> open(String text) async {
        // El menú pudo quedar abajo: se busca desde arriba.
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text(text),
          120,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      Future<void> back() async {
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
      }

      await open(l10n.printablesTitle);
      expect(find.text(l10n.boardCount(10)), findsOneWidget);
      await back();

      await open(l10n.bingoTitle);
      await open(l10n.moderator);
      expect(find.text(l10n.cardCount(1, 59)), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.newGame));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      await back();
      await open(l10n.player);
      expect(find.text(l10n.markedCount(0, 16)), findsOneWidget);
      await back();
      await back();

      await open(l10n.charadesTitle);
      await tester.tap(find.text('1 min'));
      await tester.tap(find.text('4'));
      await tester.pump();
      await tester.tap(find.text(l10n.start));
      await tester.pumpAndSettle();
      expect(find.text(l10n.round(1, 3)), findsOneWidget);
      await tester.tap(find.text(l10n.startTurn));
      await tester.pump();
      await tester.tap(find.text(l10n.guessed));
      await tester.pump(const Duration(seconds: 1));
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.pumpAndSettle();
      expect(find.text(l10n.points(1)), findsOneWidget);
      await tester.tap(find.text(l10n.nextTeam));
      await tester.pumpAndSettle();
      expect(find.text(l10n.teamBlue), findsWidgets);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.leave));
      await tester.pumpAndSettle();
      await back();

      await open(l10n.impostorTitle);
      await tester.tap(find.text(l10n.start));
      await tester.pumpAndSettle();
      for (var i = 0; i < 4; i++) {
        await tester.tap(find.text(l10n.seeSecret));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.hideSecret));
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.tap(find.text(l10n.startTalk));
      await tester.pump();
      await tester.tap(find.text(l10n.voteNow));
      await tester.pumpAndSettle();
      expect(find.text(l10n.nobodyOut), findsOneWidget);
    });

    testWidgets('$code: cada palabra de Charada cabe en la pantalla', (
      tester,
    ) async {
      phone(tester);
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: buildTheme(),
          home: CharadesPage(
            teamCount: 2,
            seconds: 1000,
            deck: WordDeck(l10n.charadesCategories, CharadesLevel.all),
          ),
        ),
      );
      await tester.pump();
      await tester.tap(find.text(l10n.startTurn));
      await tester.pump();
      for (var i = 0; i < 560; i++) {
        final word = SavedGame.usedWords.last;
        final text = tester.renderObject<RenderParagraph>(find.text(word));
        // La parte más larga entra sin partirse.
        expect(
          text.getMinIntrinsicWidth(double.infinity) <= 320,
          isTrue,
          reason: word,
        );
        expect(text.size.height, lessThan(400), reason: word);
        if (i < 559) {
          await tester.tap(find.text(l10n.skip));
          await tester.pump();
        }
      }
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('$code: los PDF se crean', (tester) async {
      await tester.runAsync(() async {
        final bytes = await boardsPdf(randomBoards(1), PdfPageFormat.a4, l10n);
        expect(bytes, isNotEmpty);
        final folder = Platform.environment['PDF_OUT'];
        if (folder != null) {
          File('$folder/tablero_$code.pdf').writeAsBytesSync(bytes);
        }
      });
    });
  }

  testWidgets('Abre en el idioma del teléfono, o en español si no lo tiene', (
    tester,
  ) async {
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final titles = {
      const Locale('en', 'US'): 'Christian\nParty Games',
      const Locale('pt', 'BR'): 'Dinâmicas\nCristãs',
      const Locale('es', 'MX'): 'Dinámicas\nCristianas',
      const Locale('fr', 'FR'): 'Dinámicas\nCristianas',
    };
    for (final MapEntry(key: locale, value: title) in titles.entries) {
      tester.platformDispatcher.localesTestValue = [locale];
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget, reason: '$locale');
    }
  });

  testWidgets('El idioma se cambia en el menú y queda guardado', (
    tester,
  ) async {
    appLanguage.value = 'es';
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Português'));
    await tester.pumpAndSettle();
    expect(find.text('Escolha um jogo'), findsOneWidget);
    expect(SavedGame.language, 'pt');
  });
}
