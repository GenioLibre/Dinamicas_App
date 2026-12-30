import 'package:flutter/material.dart';

import '../theme.dart';

/// Círculo con la inicial del jugador y un color según su lugar.
class PlayerAvatar extends StatelessWidget {
  final int index;
  final String name;
  final double radius;

  const PlayerAvatar({
    super.key,
    required this.index,
    required this.name,
    this.radius = 20,
  });

  static const _colors = [
    Color(0xFFB3263E),
    Color(0xFF2F4FA8),
    AppColors.gold,
    Color(0xFF2B7A57),
    AppColors.purple,
    Color(0xFFB03A78),
    Color(0xFF1B6F80),
    Color(0xFF8A5C00),
  ];

  @override
  Widget build(BuildContext context) {
    final color = _colors[index % _colors.length];
    return CircleAvatar(
      radius: radius,
      backgroundColor: color,
      child: Text(
        name.characters.first.toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontFamily: displayFont,
          fontSize: radius,
          height: 1,
          color: color == AppColors.gold ? AppColors.onGold : Colors.white,
        ),
      ),
    );
  }
}
