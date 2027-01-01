import 'dart:math';

import 'package:flutter/material.dart';

import '../models/card.dart';
import '../theme.dart';

/// Carta que se voltea: reverso púrpura con una cruz, o la pintura.
class MemoryCard extends StatelessWidget {
  final BingoCard card;
  final bool shown;

  /// Marco de quien encontró la pareja.
  final Color? frame;

  const MemoryCard({
    super.key,
    required this.card,
    required this.shown,
    this.frame,
  });

  static ImageProvider imageOf(BingoCard card) =>
      ResizeImage(AssetImage(card.imagePath), width: 400);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: shown ? 1 : 0),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
      builder: (_, turn, _) {
        final front = turn > 0.5;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0015)
            ..rotateY(pi * (front ? turn - 1 : turn)),
          child: front ? _front() : _back(),
        );
      },
    );
  }

  Widget _front() => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      image: DecorationImage(image: imageOf(card), fit: BoxFit.cover),
    ),
    foregroundDecoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: frame ?? AppColors.purpleLight,
        width: frame == null ? 1 : 4,
      ),
    ),
  );

  Widget _back() => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: AppColors.purple,
      borderRadius: BorderRadius.circular(8),
    ),
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.gold),
      ),
      child: const FractionallySizedBox(
        widthFactor: 0.4,
        heightFactor: 0.42,
        child: CustomPaint(painter: _CrossPainter()),
      ),
    ),
  );
}

class _CrossPainter extends CustomPainter {
  const _CrossPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.gold;
    final bar = size.width * 0.24;
    canvas
      ..drawRect(
        Rect.fromLTWH((size.width - bar) / 2, 0, bar, size.height),
        paint,
      )
      ..drawRect(Rect.fromLTWH(0, size.height * 0.26, size.width, bar), paint);
  }

  @override
  bool shouldRepaint(_CrossPainter old) => false;
}
