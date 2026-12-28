import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../theme.dart';
import '../unscramble/puzzle.dart';
import 'unscramble_page.dart';

class UnscrambleSetupPage extends StatefulWidget {
  const UnscrambleSetupPage({super.key});

  @override
  State<UnscrambleSetupPage> createState() => _UnscrambleSetupPageState();
}

class _UnscrambleSetupPageState extends State<UnscrambleSetupPage> {
  Future<void> _start(ScrambleLevel level) async {
    final words = scrambleWords(context.l10n.localeName, level);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UnscramblePage(level: level, deck: ScrambleDeck(words)),
      ),
    );
    if (mounted) setState(() {}); // El récord pudo cambiar.
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.unscrambleTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Text(
                  l10n.unscrambleRules(UnscramblePage.lives),
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 16),
                for (final level in ScrambleLevel.values)
                  Card(
                    color: AppColors.surface,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 12),
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.fromLTRB(18, 10, 14, 10),
                      title: Text(
                        l10n.scrambleLevelName(level),
                        style: const TextStyle(
                          fontFamily: displayFont,
                          fontSize: 24,
                        ),
                      ),
                      subtitle: Text(
                        '${l10n.scrambleLevelDetail(level)}\n'
                        '${l10n.record(SavedGame.scrambleRecord(level.name))}',
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.35,
                          fontWeight: FontWeight.w500,
                          color: AppColors.inkSoft,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.play_circle_fill,
                        size: 40,
                        color: AppColors.purple,
                      ),
                      onTap: () => _start(level),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
