import 'dart:async';

import 'package:cartas_cristianas/sounds.dart';

/// Las pruebas corren sin sonido.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  playSound = (_) {};
  await testMain();
}
