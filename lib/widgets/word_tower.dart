import 'package:flutter/material.dart';

import '../theme.dart';

/// Torre con una palabra por piso; la primera queda abajo.
class WordTower extends StatelessWidget {
  final List<String> words;

  /// Cuántos pisos de arriba se ven; null los muestra todos.
  final int? visible;

  /// El piso de arriba cae al aparecer.
  final bool dropLast;

  const WordTower({
    super.key,
    required this.words,
    this.visible,
    this.dropLast = false,
  });

  static const _floorHeight = 44.0;

  @override
  Widget build(BuildContext context) {
    final hidden = visible == null
        ? 0
        : (words.length - visible!).clamp(0, words.length);
    final still = MediaQuery.disableAnimationsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = words.length - 1; i >= hidden; i--)
          if (i == words.length - 1)
            TweenAnimationBuilder<double>(
              key: ValueKey(words.length),
              tween: Tween(begin: dropLast && !still ? -140 : 0, end: 0),
              duration: const Duration(milliseconds: 650),
              curve: Curves.bounceOut,
              builder: (_, dy, child) =>
                  Transform.translate(offset: Offset(0, dy), child: child),
              child: Column(children: [_battlements(i), _floor(i)]),
            )
          else
            _floor(i),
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
    height: _floorHeight,
    margin: const EdgeInsets.only(bottom: 2),
    padding: const EdgeInsets.symmetric(horizontal: 14),
    color: _color(floor),
    alignment: Alignment.center,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        words[floor],
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontFamily: displayFont,
          fontSize: 21,
          color: floor.isEven ? Colors.white : AppColors.onGold,
        ),
      ),
    ),
  );
}
