import 'package:flutter/material.dart';

import '../ads.dart';
import '../l10n/l10n.dart';
import '../theme.dart';

/// Política de privacidad. El mismo texto está en docs/privacidad.html.
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                for (final paragraph in l10n.privacyText.split('\n'))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      paragraph,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.35,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ValueListenableBuilder(
                  valueListenable: Ads.canChangeConsent,
                  builder: (_, available, _) => available
                      ? FilledButton(
                          onPressed: Ads.changeConsent,
                          child: Text(l10n.adChoices),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
