import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/saved_game.dart';

void main() {
  testWidgets('Los favoritos van primero, y se recuerdan', (tester) async {
    SharedPreferences.setMockInitialValues({
      // Un juego que ya no existe no estorba.
      'menu.favoritos': ['borrado'],
    });
    await SavedGame.init();
    appLanguage.value = 'es';
    tester.view.physicalSize = const Size(500, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    double top(String text) => tester.getTopLeft(find.text(text)).dy;

    expect(find.text('Favoritos'), findsNothing);
    Future<void> star(String game) async {
      await tester.tap(
        find.descendant(
          of: find.ancestor(of: find.text(game), matching: find.byType(Card)),
          matching: find.byType(IconButton),
        ),
      );
      await tester.pumpAndSettle();
    }

    await star('El Impostor');
    await star('Memoria');
    expect(SavedGame.favorites, ['borrado', 'impostor', 'memoria']);
    final order = [
      'Favoritos',
      'El Impostor',
      'Memoria',
      'Más juegos',
      'Bingo Cristiano',
      'Carta Oculta',
    ].map(top).toList();
    expect(order, [...order]..sort());

    // Al volver a abrir siguen ahí.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(top('El Impostor'), lessThan(top('Bingo Cristiano')));

    await star('El Impostor');
    await star('Memoria');
    expect(find.text('Favoritos'), findsNothing);
    expect(find.text('Elige un juego'), findsOneWidget);
    expect(top('Bingo Cristiano'), lessThan(top('Memoria')));
  });
}
