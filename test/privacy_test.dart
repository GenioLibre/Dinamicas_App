import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cartas_cristianas/ads.dart';
import 'package:cartas_cristianas/l10n/l10n.dart';
import 'package:cartas_cristianas/main.dart';
import 'package:cartas_cristianas/widgets/ad_space.dart';

void main() {
  tearDown(() => Ads.canChangeConsent.value = false);

  testWidgets('Sin anuncio, su espacio no ocupa lugar', (tester) async {
    appLanguage.value = 'es';
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(AdSpace)).height, 0);
  });

  for (final code in ['es', 'en', 'pt']) {
    testWidgets('$code: se lee la privacidad desde el menú', (tester) async {
      appLanguage.value = code;
      final l10n = lookupAppLocalizations(Locale(code));
      Ads.canChangeConsent.value = true;
      await tester.pumpWidget(const MyApp());
      final button = find.text(l10n.privacyTitle);
      await tester.scrollUntilVisible(button, 200);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text(l10n.privacyText.split('\n').first), findsOneWidget);
      await tester.scrollUntilVisible(find.text(l10n.adChoices), 200);
    });
  }
}
