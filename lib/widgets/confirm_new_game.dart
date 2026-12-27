import 'package:flutter/material.dart';
import '../l10n/l10n.dart';

/// Pregunta antes de borrar la partida en curso.
Future<bool> confirmNewGame(BuildContext context, String message) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.newGameQuestion),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.startOver),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
