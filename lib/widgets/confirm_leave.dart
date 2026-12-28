import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// Pregunta antes de abandonar una partida en curso.
Future<bool> confirmLeave(BuildContext context, String message) async {
  final leave = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.leaveQuestion),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.leave),
        ),
      ],
    ),
  );
  return leave ?? false;
}
