import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/bingo_win.dart';
import 'package:cartas_cristianas/models/card.dart';

void main() {
  testWidgets('Las cartas no se repiten y sus imágenes existen', (tester) async {
    expect(bingoCards.map((c) => c.number).toSet().length, bingoCards.length);
    expect(bingoCards.map((c) => c.name).toSet().length, bingoCards.length);

    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final assets = manifest.listAssets().where((a) => a.startsWith('assets/cartas/'));
    expect(bingoCards.map((c) => c.imagePath).toSet(), assets.toSet());
  });

  testWidgets('El narrador canta una carta y avanza a la siguiente', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Bingo Cristiano'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Narrador'));
    await tester.pumpAndSettle();
    expect(find.text('1/${bingoCards.length}'), findsOneWidget);

    await tester.ensureVisible(find.text('Siguiente Carta'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente Carta'));
    await tester.pump();
    expect(find.text('2/${bingoCards.length}'), findsOneWidget);
  });

  testWidgets('El jugador puede marcar una carta', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Bingo Cristiano'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jugador'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsNothing);

    await tester.tap(find.descendant(of: find.byType(GridView), matching: find.byType(Card)).first);
    await tester.pump();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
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
    await tester.tap(find.text('Bingo Cristiano'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jugador'));
    await tester.pumpAndSettle();

    final cards = find.descendant(of: find.byType(GridView), matching: find.byType(Card));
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
}
