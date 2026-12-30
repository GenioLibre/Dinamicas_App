import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../sounds.dart';
import '../theme.dart';

/// Apaga o enciende los sonidos de todos los juegos.
class SoundButton extends StatefulWidget {
  const SoundButton({super.key});

  @override
  State<SoundButton> createState() => _SoundButtonState();
}

class _SoundButtonState extends State<SoundButton> {
  bool _muted = SavedGame.muted;

  void _toggle() {
    setState(() => SavedGame.muted = _muted = !_muted);
    if (!_muted) playSound(Sound.correct);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _muted ? context.l10n.soundOn : context.l10n.soundOff,
      onPressed: _toggle,
      color: AppColors.ink,
      icon: Icon(_muted ? Icons.volume_off : Icons.volume_up),
    );
  }
}
