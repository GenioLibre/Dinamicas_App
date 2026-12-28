import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/card.dart';
import 'package:cartas_cristianas/printing/printables.dart';

/// Guarda los PDF para mirarlos: PDF_OUT=/carpeta flutter test
void _keep(String name, List<int> bytes) {
  final folder = Platform.environment['PDF_OUT'];
  if (folder != null) File('$folder/$name').writeAsBytesSync(bytes);
}

int _pages(List<int> bytes) =>
    RegExp(r'/Type\s*/Page\b').allMatches(String.fromCharCodes(bytes)).length;

void main() {
  setUp(() => appLanguage.value = 'es');

  final l10n = lookupAppLocalizations(const Locale('es'));

  test('Cada tablero tiene 16 cartas distintas y no se repite', () {
    final boards = randomBoards(50);
    expect(boards.length, 50);
    for (final board in boards) {
      expect(board.toSet().length, 16);
    }
    final keys = boards.map(
      (b) => (b.map((c) => c.number).toList()..sort()).join(','),
    );
    expect(keys.toSet().length, 50);
  });

  testWidgets('El PDF de tableros trae una hoja por tablero', (tester) async {
    await tester.runAsync(() async {
      final bytes = await boardsPdf(randomBoards(3), PdfPageFormat.a4, l10n);
      expect(_pages(bytes), 3);
      _keep('tableros.pdf', bytes);
    });
  });

  testWidgets('El PDF de 3x3 trae nueve cartas por tablero', (tester) async {
    final boards = randomBoards(50, size: 3);
    for (final board in boards) {
      expect(board.toSet().length, 9);
    }
    await tester.runAsync(() async {
      final bytes = await boardsPdf(
        boards.take(2).toList(),
        PdfPageFormat.a4,
        l10n,
      );
      expect(_pages(bytes), 2);
      _keep('tableros3.pdf', bytes);
    });
  });

  testWidgets('El PDF de cartas trae todas, nueve por hoja', (tester) async {
    await tester.runAsync(() async {
      final bytes = await allCardsPdf(PdfPageFormat.letter, l10n);
      expect(_pages(bytes), (bingoCards.length / 9).ceil());
      _keep('cartas.pdf', bytes);
    });
  });

  testWidgets('Se elige la cantidad de tableros', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.scrollUntilVisible(find.text('Imprimibles'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Imprimibles'));
    await tester.pumpAndSettle();
    expect(find.text('10 tableros'), findsOneWidget);
    expect(find.textContaining('16 cartas por hoja'), findsOneWidget);

    await tester.ensureVisible(find.text('3 × 3'));
    await tester.tap(find.text('3 × 3'));
    await tester.pump();
    expect(find.textContaining('9 cartas por hoja'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Más tableros'));
    await tester.tap(find.byTooltip('Más tableros'));
    await tester.pump();
    expect(find.text('11 tableros'), findsOneWidget);
  });
}
