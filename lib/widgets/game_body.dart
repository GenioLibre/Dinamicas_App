import 'package:flutter/material.dart';

/// Contenido con un botón grande fijo abajo.
class GameBody extends StatelessWidget {
  final Widget child;
  final Widget button;
  final Widget? secondary; // Debajo del botón grande

  const GameBody({
    super.key,
    required this.child,
    required this.button,
    this.secondary,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              Expanded(child: child),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: button,
                ),
              ),
              if (secondary != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: secondary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
