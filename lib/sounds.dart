import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'models/saved_game.dart';

enum Sound {
  /// Palabra adivinada.
  correct('acierto'),

  /// Letras completas, pero en mal orden.
  wrong('error'),

  /// Palabra pasada o carta nueva.
  pass('pase'),

  /// Últimos segundos.
  tick('tic'),

  /// Se acabó el tiempo.
  timeUp('campana'),

  /// Fila, columna o diagonal de bingo.
  line('linea'),

  /// Logro a medias, como un empate.
  achievement('logro'),

  /// Alguien ganó.
  win('victoria');

  const Sound(this.file);

  final String file;
}

/// Reproduce un sonido. Las pruebas lo cambian por uno mudo.
void Function(Sound) playSound = _play;

/// Segundos finales que suenan uno a uno.
const tickSeconds = 5;

final Map<Sound, AudioPlayer> _players = {};

Future<void> _play(Sound sound) async {
  // La vibración avisa aunque el sonido esté apagado.
  if (sound == Sound.timeUp) HapticFeedback.vibrate();
  if (SavedGame.muted) return;
  try {
    if (_players.isEmpty) await _mixWithMusic();
    final player = _players[sound] ??= AudioPlayer();
    await player.play(AssetSource('sonidos/${sound.file}.wav'));
  } catch (error) {
    debugPrint('Sin sonido: $error');
  }
}

/// Evita que un sonido corte la música que ya suena en el teléfono.
Future<void> _mixWithMusic() async {
  try {
    await AudioPlayer.global.setAudioContext(
      AudioContextConfig(focus: AudioContextConfigFocus.mixWithOthers).build(),
    );
  } catch (error) {
    debugPrint('Sin mezcla de audio: $error');
  }
}
