import 'package:flutter/material.dart';

import '../theme.dart';

/// Torre de [floors] pisos, con ventanas y almenas.
class Tower extends StatelessWidget {
  final int floors;

  /// Cuántos pisos de arriba se ven; null los muestra todos.
  final int? visible;

  /// El piso de arriba cae al aparecer.
  final bool dropLast;

  const Tower({
    super.key,
    required this.floors,
    this.visible,
    this.dropLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final top = floors - 1;
    final lowest = visible == null ? 0 : (floors - visible!).clamp(0, floors);
    final still = MediaQuery.disableAnimationsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<double>(
          key: ValueKey(floors),
          tween: Tween(begin: dropLast && !still ? -140 : 0, end: 0),
          duration: const Duration(milliseconds: 650),
          curve: Curves.bounceOut,
          builder: (_, dy, child) =>
              Transform.translate(offset: Offset(0, dy), child: child),
          child: Column(children: [_battlements(top), _floor(top)]),
        ),
        for (var i = top - 1; i >= lowest; i--) _floor(i),
        // El suelo solo se ve si se ve el primer piso.
        if (lowest == 0)
          Container(
            width: 300,
            height: 10,
            decoration: BoxDecoration(
              color: AppColors.purpleDeep,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
      ],
    );
  }

  static Color _color(int floor) =>
      floor.isEven ? AppColors.purple : AppColors.gold;

  Widget _battlements(int floor) => SizedBox(
    width: 240,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 6; i++)
          Container(width: 24, height: 12, color: _color(floor)),
      ],
    ),
  );

  Widget _floor(int floor) => Container(
    width: 240,
    height: 44,
    margin: const EdgeInsets.only(bottom: 2),
    color: _color(floor),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (var i = 0; i < 3; i++)
          Container(
            width: 18,
            height: 26,
            decoration: BoxDecoration(
              color: floor.isEven ? AppColors.gold : AppColors.purpleDeep,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(9),
              ),
            ),
          ),
      ],
    ),
  );
}
