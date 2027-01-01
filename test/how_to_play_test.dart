import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/models/saved_game.dart';
import 'package:cartas_cristianas/pages/hidden_page.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SavedGame.init();
  });

  for (final code in ['es', 'en', 'pt']) {
    testWidgets('$code: salen solas la primera vez, y luego con el botón', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      appLanguage.value = code;
      final l10n = lookupAppLocalizations(Locale(code));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      for (final (title, steps, tip) in [
        (l10n.bingoTitle, l10n.bingoSteps, l10n.bingoTip),
        (
          l10n.hiddenTitle,
          l10n.hiddenSteps(HiddenPage.answerSeconds),
          l10n.hiddenTip,
        ),
        (l10n.memoryTitle, l10n.memorySteps, l10n.memoryTip),
        (l10n.charadesTitle, l10n.charadesSteps, l10n.charadesTip),
        (l10n.unscrambleTitle, l10n.unscrambleSteps(3), l10n.unscrambleTip(3)),
        (l10n.impostorTitle, l10n.impostorSteps, l10n.impostorTip),
      ]) {
        Future<void> enter() async {
          await tester.scrollUntilVisible(
            find.text(title),
            100,
            scrollable: find.byType(Scrollable).first,
          );
          await tester.pumpAndSettle();
          await tester.tap(find.text(title));
          await tester.pumpAndSettle();
        }

        await enter();
        for (final step in steps.split('\n')) {
          expect(find.text(step), findsOneWidget, reason: title);
        }
        // En un teléfono pequeño se llega hasta el final.
        await tester.ensureVisible(find.text(tip));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.understood));
        await tester.pumpAndSettle();
        expect(find.text(l10n.understood), findsNothing);

        await tester.tap(find.byTooltip(l10n.instructions));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.understood));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();

        await enter();
        expect(find.text(l10n.understood), findsNothing, reason: title);
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
      }
    });
  }
}
