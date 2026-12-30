import 'package:flutter/material.dart';

import '../theme.dart';

/// Palabra tan grande como quepa sin partir ninguna de sus partes.
class FittedWord extends StatelessWidget {
  final String text;
  final Color? color;

  const FittedWord(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final longest = text
        .split(' ')
        .fold(0, (n, part) => part.length > n ? part.length : n);
    final width = MediaQuery.sizeOf(context).width - 40;
    return Text(
      text,
      textAlign: TextAlign.center,
      textScaler: TextScaler.noScaling,
      style: TextStyle(
        fontFamily: displayFont,
        fontSize: (width / (longest * 0.66)).clamp(26.0, 60.0),
        height: 1.08,
        color: color,
      ),
    );
  }
}
