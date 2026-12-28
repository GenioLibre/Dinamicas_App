import 'package:flutter/material.dart';

import '../theme.dart';

/// Torre de [floors] pisos, con ventanas y almenas.
class Tower extends StatelessWidget {
  final int floors;

  /// Cuántos pisos de arriba se ven; null los muestra todos.
  final int? visible;

  /// El piso de arriba cae al aparecer.
  final bool dropLast;

  /// Color de los pisos, que alternan con uno más claro.
  /// Sin él, la torre va en púrpura y oro.
  final Color? color;
  final Color windowColor;

  const Tower({
    super.key,
    required this.floors,
    this.color,
    this.windowColor = Colors.white,
    this.visible,
    this.dropLast = false,
  });

  static const width = 300.0;
  static const _ground = 10.0;
  static const _top = 12.0;
  static const _floorHeight = 46.0;

  /// Alto de una torre completa.
  static double heightOf(int floors) =>
      _ground + (floors == 0 ? 0 : _top + floors * _floorHeight);

  @override
  Widget build(BuildContext context) {
    final top = floors - 1;
    final lowest = visible == null ? 0 : (floors - visible!).clamp(0, floors);
    final still = MediaQuery.disableAnimationsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (floors > 0)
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
            width: width,
            height: _ground,
            decoration: BoxDecoration(
              color: AppColors.purpleDeep,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
      ],
    );
  }

  Color _color(int floor) => switch (color) {
    null => floor.isEven ? AppColors.purple : AppColors.gold,
    final color => floor.isEven ? color : Color.lerp(color, Colors.white, .22)!,
  };

  Color _window(int floor) => color != null
      ? windowColor
      : floor.isEven
      ? AppColors.gold
      : AppColors.purpleDeep;

  Widget _battlements(int floor) => SizedBox(
    width: 240,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 6; i++)
          Container(width: 24, height: _top, color: _color(floor)),
      ],
    ),
  );

  Widget _floor(int floor) => Container(
    width: 240,
    height: _floorHeight - 2,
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
              color: _window(floor),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(9),
              ),
            ),
          ),
      ],
    ),
  );
}
