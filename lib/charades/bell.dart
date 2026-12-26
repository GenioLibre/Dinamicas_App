import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Aviso de fin de turno. Las pruebas lo cambian por uno mudo.
Future<void> Function() ringBell = _ring;

AudioPlayer? _player;

Future<void> _ring() async {
  HapticFeedback.vibrate();
  try {
    final player = _player ??= AudioPlayer();
    await player.play(AssetSource('sonidos/campana.wav'));
  } catch (error) {
    debugPrint('Sin sonido: $error');
  }
}
