import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/models/card.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/narrator_page.dart';
import 'package:cartas_cristianas/pages/player_page.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/loteria_card.dart';

/// Abre la pantalla como si la app acabara de arrancar.
Future<void> _open(WidgetTester tester, Widget page) async {
  await tester.pumpWidget(const SizedBox());
  await SavedGame.init();
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildTheme(),
      home: page,
    ),
  );
  await tester.pumpAndSettle();
}

List<int> _shownCards(WidgetTester tester) => [
  for (final card in tester.widgetList<LoteriaCard>(find.byType(LoteriaCard)))
    card.card.number,
];

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('El moderador recupera su historial al volver', (tester) async {
    await _open(tester, const NarratorPage());
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Siguiente carta'));
      await tester.pumpAndSettle();
    }
    final before = _shownCards(tester);

    await _open(tester, const NarratorPage());
    expect(find.text('Carta 4 de ${bingoCards.length}'), findsOneWidget);
    expect(_shownCards(tester), before);
  });

  testWidgets('El moderador confirma antes de borrar el historial', (
    tester,
  ) async {
    await _open(tester, const NarratorPage());
    await tester.tap(find.text('Siguiente carta'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Nuevo juego'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Carta 2 de ${bingoCards.length}'), findsOneWidget);

    await tester.tap(find.byTooltip('Nuevo juego'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar de cero'));
    await tester.pumpAndSettle();
    expect(find.text('Carta 1 de ${bingoCards.length}'), findsOneWidget);
    expect(SavedGame.drawn.length, 1);
  });

  testWidgets('Salen las 59 cartas sin repetir', (tester) async {
    await _open(tester, const NarratorPage());
    for (var i = 1; i < bingoCards.length; i++) {
      await tester.tap(find.text('Siguiente carta'));
      await tester.pump();
    }
    expect(SavedGame.drawn.toSet().length, bingoCards.length);

    await tester.tap(find.text('Siguiente carta'));
    await tester.pumpAndSettle();
    expect(find.text('¡Fin del juego!'), findsOneWidget);
  });

  testWidgets('El jugador recupera tablero y marcas al volver', (tester) async {
    await _open(tester, const PlayerPage());
    await tester.tap(find.byType(LoteriaCard).at(1));
    await tester.tap(find.byType(LoteriaCard).at(2));
    await tester.pumpAndSettle();
    final before = _shownCards(tester);

    await _open(tester, const PlayerPage());
    expect(find.text('2 de 16 marcadas'), findsOneWidget);
    expect(_shownCards(tester), before);
    expect(SavedGame.marked.toSet(), {1, 2});
  });

  testWidgets('Se juega en 3x3 y el tamaño queda guardado', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await _open(tester, const PlayerPage());
    expect(find.text('0 de 16 marcadas'), findsOneWidget);

    await tester.tap(find.text('3 × 3'));
    await tester.pumpAndSettle();
    expect(find.text('0 de 9 marcadas'), findsOneWidget);
    expect(SavedGame.board.toSet().length, 9);

    for (final cell in [0, 4, 8]) {
      await tester.tap(find.byType(LoteriaCard).at(cell));
      await tester.pumpAndSettle();
    }
    expect(find.text('¡Diagonal!'), findsOneWidget);
    await tester.tap(find.text('Seguir jugando'));
    await tester.pumpAndSettle();

    await _open(tester, const PlayerPage());
    expect(find.text('3 de 9 marcadas'), findsOneWidget);

    // Con marcas, cambiar de tamaño pide confirmación.
    await tester.tap(find.text('4 × 4'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('3 de 9 marcadas'), findsOneWidget);

    await tester.tap(find.text('4 × 4'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar de cero'));
    await tester.pumpAndSettle();
    expect(find.text('0 de 16 marcadas'), findsOneWidget);
  });

  testWidgets('Un tablero guardado incompleto se reemplaza', (tester) async {
    SharedPreferences.setMockInitialValues({
      'bingo.jugador.tablero': ['1', '2', '999', 'x'],
      'bingo.jugador.marcadas': ['0', '1'],
    });
    await _open(tester, const PlayerPage());
    expect(SavedGame.board.toSet().length, 16);
    expect(find.text('0 de 16 marcadas'), findsOneWidget);
  });
}
