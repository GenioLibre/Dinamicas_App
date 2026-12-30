import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/card_review_page.dart';
import 'package:cartas_cristianas/pages/narrator_page.dart';
import 'package:cartas_cristianas/pages/player_page.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/loteria_card.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SavedGame.init();
  });

  Future<void> pump(
    WidgetTester tester,
    Widget page, {
    String code = 'es',
    Size size = const Size(360, 800),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        locale: Locale(code),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildTheme(),
        home: page,
      ),
    );
    await tester.pumpAndSettle();
  }

  List<LoteriaCard> reviewed(WidgetTester tester) => tester
      .widgetList<LoteriaCard>(
        find.descendant(
          of: find.byType(CardReviewPage),
          matching: find.byType(LoteriaCard),
        ),
      )
      .toList();

  testWidgets('Moderador: Terminar juego lista lo que salió, en orden', (
    tester,
  ) async {
    // Zarza, Arca de la Alianza, Ángel, Cruz.
    SavedGame.drawn = [10, 9, 15, 1];
    await pump(tester, const NarratorPage());
    await tester.tap(find.text('Terminar juego'));
    await tester.pumpAndSettle();
    expect(find.text('Salieron 4 cartas'), findsOneWidget);
    expect(reviewed(tester).map((c) => c.card.number), [15, 9, 1, 10]);
    expect(find.text('El Arca de la Alianza'), findsOneWidget);

    await tester.tap(find.text('El Arca de la Alianza'));
    await tester.pumpAndSettle();
    expect(reviewed(tester).map((c) => c.marked), [false, true, false, false]);

    await tester.tap(find.text('Seguir jugando'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Carta 4 de'), findsOneWidget);
    expect(SavedGame.drawn, [10, 9, 15, 1]);

    await tester.tap(find.text('Terminar juego'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nuevo juego'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar de cero'));
    await tester.pumpAndSettle();
    expect(SavedGame.drawn.length, 1);
  });

  testWidgets('Jugador: Revisar tras BINGO, sin perder el tablero', (
    tester,
  ) async {
    SavedGame.board = [for (var i = 1; i <= 9; i++) i];
    SavedGame.marked = [for (var i = 0; i < 8; i++) i];
    await pump(tester, const PlayerPage());
    await tester.tap(find.byType(LoteriaCard).at(8));
    await tester.pumpAndSettle();
    expect(find.text('🎉 BINGO 🎉'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Revisar'));
    await tester.pumpAndSettle();
    expect(reviewed(tester).length, 9);
    await tester.tap(find.text('Volver al tablero'));
    await tester.pumpAndSettle();
    expect(find.text('9 de 9 marcadas'), findsOneWidget);
  });

  testWidgets('Jugador: con una línea se revisan solo sus cartas', (
    tester,
  ) async {
    SavedGame.board = [for (var i = 1; i <= 9; i++) i];
    SavedGame.marked = [0, 1, 5];
    await pump(tester, const PlayerPage());
    expect(find.text('Revisar'), findsNothing);
    await tester.tap(find.byType(LoteriaCard).at(2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revisar'));
    await tester.pumpAndSettle();
    expect(reviewed(tester).map((c) => c.card.number).toSet(), {1, 2, 3});
  });

  for (final code in ['es', 'en', 'pt']) {
    testWidgets('$code: caben en un teléfono pequeño', (tester) async {
      final l10n = lookupAppLocalizations(Locale(code));
      const small = Size(320, 568);
      SavedGame.drawn = [for (var i = 1; i <= 59; i++) i];
      await pump(tester, const NarratorPage(), code: code, size: small);
      await tester.tap(find.text(l10n.endGame));
      await tester.pumpAndSettle();
      expect(find.text(l10n.drawnCards(59)), findsOneWidget);
      SavedGame.board = [for (var i = 1; i <= 16; i++) i];
      SavedGame.marked = [0, 1, 2, 3];
      await pump(tester, const PlayerPage(), code: code, size: small);
      await tester.tap(find.text(l10n.review));
      await tester.pumpAndSettle();
      expect(find.text(l10n.reviewHelp), findsOneWidget);
    });
  }
}
