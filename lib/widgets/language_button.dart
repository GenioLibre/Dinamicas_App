import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../theme.dart';

/// Muestra el idioma actual y deja cambiarlo.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final current = Localizations.localeOf(context).languageCode;
    return PopupMenuButton<String>(
      tooltip: context.l10n.language,
      initialValue: current,
      onSelected: (code) {
        SavedGame.language = code;
        appLanguage.value = code;
      },
      itemBuilder: (_) => [
        for (final MapEntry(:key, :value) in languageNames.entries)
          PopupMenuItem(value: key, child: Text(value)),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            const Icon(Icons.language, color: AppColors.ink),
            Text(
              languageNames[current]!,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
