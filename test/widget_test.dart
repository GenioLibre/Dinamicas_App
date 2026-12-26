import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/bingo_win.dart';
import 'package:cartas_cristianas/models/card.dart';
import 'package:cartas_cristianas/theme.dart';
import 'package:cartas_cristianas/widgets/loteria_card.dart';

void main() {
  // Letra real de las cartas: la de prueba es más ancha.
  setUpAll(() async {
    final font = FontLoader('BricolageCondensed')
      ..addFont(rootBundle.load('assets/fonts/BricolageGrotesque-CondensedBold.ttf'));
    await font.load();
  });

  testWidgets('Las cartas no se repiten y sus imágenes existen', (tester) async {
    expect(bingoCards.map((c) => c.number).toSet().length, bingoCards.length);
    expect(bingoCards.map((c) => c.name).toSet().length, bingoCards.length);

    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final assets = manifest.listAssets().where((a) => a.startsWith('assets/cartas/'));
    expect(bingoCards.map((c) => c.imagePath).toSet(), assets.toSet());
  });

  testWidgets('El moderador canta una carta y avanza a la siguiente', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.scrollUntilVisible(find.text('Bingo Cristiano'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bingo Cristiano'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Moderador'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Moderador'));
    await tester.pumpAndSettle();
    expect(find.text('Carta 1 de ${bingoCards.length}'), findsOneWidget);

    await tester.ensureVisible(find.text('Siguiente carta'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente carta'));
    await tester.pump();
    expect(find.text('Carta 2 de ${bingoCards.length}'), findsOneWidget);
  });

  testWidgets('El jugador puede marcar una carta', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.scrollUntilVisible(find.text('Bingo Cristiano'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bingo Cristiano'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jugador'));
    await tester.pumpAndSettle();
    expect(find.text('0 de 16 marcadas'), findsOneWidget);

    await tester.tap(find.descendant(of: find.byType(GridView), matching: find.byType(LoteriaCard)).first);
    await tester.pump();
    expect(find.text('1 de 16 marcadas'), findsOneWidget);
  });

  test('Gana por fila, columna, diagonal y tablero completo', () {
    expect(winsAt(5, {4, 5, 6}, 4), isEmpty);
    expect(winsAt(5, {4, 5, 6, 7}, 4), {BingoWin.row});
    expect(winsAt(9, {1, 5, 9, 13}, 4), {BingoWin.column});
    expect(winsAt(0, {0, 5, 10, 15}, 4), {BingoWin.diagonal});
    expect(winsAt(6, {3, 6, 9, 12}, 4), {BingoWin.diagonal});
    // Cuatro seguidas que cruzan de fila no son línea.
    expect(winsAt(4, {2, 3, 4, 5}, 4), isEmpty);
    // Una línea ya hecha no se vuelve a anunciar al marcar otra carta.
    expect(winsAt(8, {0, 1, 2, 3, 8}, 4), isEmpty);
    // Una carta puede cerrar dos líneas.
    expect(winsAt(0, {0, 1, 2, 3, 4, 8, 12}, 4), {BingoWin.row, BingoWin.column});
    expect(winsAt(0, {for (var i = 0; i < 16; i++) i}, 4), {BingoWin.full});
  });

  testWidgets('Tras una línea se puede seguir hasta llenar el tablero', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.scrollUntilVisible(find.text('Bingo Cristiano'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bingo Cristiano'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jugador'));
    await tester.pumpAndSettle();

    final cards = find.descendant(of: find.byType(GridView), matching: find.byType(LoteriaCard));
    expect(cards, findsNWidgets(16));
    for (var i = 0; i < 16; i++) {
      await tester.tap(cards.at(i));
      await tester.pumpAndSettle();
      if (i == 3) expect(find.text('¡Línea!'), findsOneWidget);
      if (i < 15 && find.byType(AlertDialog).evaluate().isNotEmpty) {
        await tester.tap(find.text('Seguir jugando'));
        await tester.pumpAndSettle();
      }
    }
    expect(find.text(BingoWin.full.title), findsOneWidget);
    expect(find.text('Seguir jugando'), findsNothing);
  });

  test('Las casillas ganadoras son las de líneas completas', () {
    expect(winningCells({0, 1, 2, 7}, 4), isEmpty);
    expect(winningCells({0, 1, 2, 3, 7}, 4), {0, 1, 2, 3});
    expect(winningCells({3, 6, 9, 12, 0}, 4), {3, 6, 9, 12});
  });

  testWidgets('Charada sale en el menú pero aún no se abre', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.scrollUntilVisible(find.text('Charada'), 200);
    await tester.pumpAndSettle();
    expect(find.text('Próximamente'), findsOneWidget);

    await tester.tap(find.text('Charada'));
    await tester.pumpAndSettle();
    expect(find.text('Próximamente'), findsOneWidget);
  });

  testWidgets('Los nombres caben en el tablero de un teléfono de 360', (tester) async {
    for (final card in bingoCards) {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(width: 76, height: 118, child: LoteriaCard(card: card)),
          ),
          theme: buildTheme(),
        ),
      );
      final name = tester.renderObject<RenderParagraph>(find.text(card.name));
      expect(name.didExceedMaxLines, isFalse, reason: card.name);
    }
  });
}
