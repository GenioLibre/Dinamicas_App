import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cartas_cristianas/main.dart';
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
}
