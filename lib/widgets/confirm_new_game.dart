import 'package:flutter/material.dart';

/// Pregunta antes de borrar la partida en curso.
Future<bool> confirmNewGame(BuildContext context, String message) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('¿Nuevo juego?'),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Empezar de cero'),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
