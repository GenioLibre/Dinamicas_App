import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../theme.dart';

/// Botón «?» con las instrucciones de un juego.
/// Se abren solas la primera vez que se entra.
class HowToPlayButton extends StatefulWidget {
  /// Nombre fijo del juego, para recordar que ya se vieron.
  final String id;
  final String title;

  /// Un paso por línea.
  final String steps;
  final String goal;
  final String tip;

  const HowToPlayButton({
    super.key,
    required this.id,
    required this.title,
    required this.steps,
    required this.goal,
    required this.tip,
  });

  @override
  State<HowToPlayButton> createState() => _HowToPlayButtonState();
}

class _HowToPlayButtonState extends State<HowToPlayButton> {
  @override
  void initState() {
    super.initState();
    if (SavedGame.sawHelp(widget.id)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      SavedGame.rememberHelp(widget.id);
      _open();
    });
  }

  void _open() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      constraints: const BoxConstraints(maxWidth: 560),
      builder: (_) => _Instructions(widget),
    );
  }

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: context.l10n.instructions,
    onPressed: _open,
    icon: const Icon(Icons.help_outline),
  );
}

class _Instructions extends StatelessWidget {
  final HowToPlayButton game;

  const _Instructions(this.game);

  static const _text = TextStyle(
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.instructions,
                  style: _text.copyWith(color: AppColors.inkSoft),
                ),
                Text(
                  game.title,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontSize: 32,
                    height: 1.15,
                    color: AppColors.purple,
                  ),
                ),
                const SizedBox(height: 16),
                for (final (i, step) in game.steps.split('\n').indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 32,
                          child: Text(
                            '${i + 1}',
                            style: const TextStyle(
                              fontFamily: displayFont,
                              fontSize: 22,
                              height: 1.1,
                              color: AppColors.purple,
                            ),
                          ),
                        ),
                        Expanded(child: Text(step, style: _text)),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.whoWins,
                        style: _text.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(game.goal, style: _text),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  game.tip,
                  style: _text.copyWith(fontSize: 16, color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(60),
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.onGold,
              ),
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.understood),
            ),
          ),
        ),
      ],
    );
  }
}
