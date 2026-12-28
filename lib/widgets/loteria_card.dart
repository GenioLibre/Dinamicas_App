import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/card.dart';
import '../theme.dart';

/// Carta impresa: marco blanco, pintura y nombre debajo.
/// Con [marked] lleva una ficha encima; con [winning] el marco se ilumina.
class LoteriaCard extends StatelessWidget {
  final BingoCard card;
  final double nameSize;
  final int nameLines;
  final bool showName;
  final bool marked;
  final bool winning;

  const LoteriaCard({
    super.key,
    required this.card,
    this.nameSize = 13.5,
    this.nameLines = 2,
    this.showName = true,
    this.marked = false,
    this.winning = false,
  });

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2);
    return LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth;
        final frame = (width * 0.035).clamp(2.0, 9.0);
        final pixels = (width * MediaQuery.devicePixelRatioOf(context)).round();
        return DecoratedBox(
          decoration: BoxDecoration(
            color: winning ? AppColors.gold : Colors.white,
            borderRadius: BorderRadius.circular(frame + 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x3324172F),
                offset: Offset(0, 3),
                blurRadius: 5,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(frame),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: Image.asset(
                          card.imagePath,
                          fit: BoxFit.cover,
                          cacheWidth: pixels.clamp(1, 1024),
                          excludeFromSemantics: true,
                          errorBuilder: (_, _, _) => const ColoredBox(
                            color: AppColors.surface,
                            child: Icon(
                              Icons.broken_image,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: _Chip(visible: marked, size: width * 0.6),
                      ),
                    ],
                  ),
                ),
                if (showName)
                  SizedBox(
                    height: scaler.scale(nameSize) * (nameLines + 0.5),
                    child: Center(
                      child: nameLines == 1
                          ? FittedBox(
                              fit: BoxFit.scaleDown,
                              child: _name(context, scaler),
                            )
                          : _name(context, scaler),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _name(BuildContext context, TextScaler scaler) => Text(
    context.l10n.cardName(card),
    textAlign: TextAlign.center,
    textScaler: scaler,
    maxLines: nameLines,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      fontSize: nameSize,
      height: 1,
      fontFamily: 'BricolageCondensed',
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
  );
}

/// Ficha que cae sobre la carta.
class _Chip extends StatelessWidget {
  final bool visible;
  final double size;

  const _Chip({required this.visible, required this.size});

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: duration,
      child: AnimatedScale(
        scale: visible ? 1 : 1.8,
        duration: duration,
        curve: Curves.easeIn,
        child: Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(size * 0.11),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: Alignment(-0.35, -0.45),
              radius: 0.95,
              colors: [
                AppColors.purpleLight,
                AppColors.purple,
                AppColors.purpleDeep,
              ],
              stops: [0, 0.45, 1],
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0x80000000),
                offset: Offset(0, 3),
                blurRadius: 5,
              ),
            ],
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white54, width: 1.5),
            ),
            child: Icon(Icons.check, color: Colors.white, size: size * 0.5),
          ),
        ),
      ),
    );
  }
}

/// Abanico de cartas, como una mano abierta.
class CardFan extends StatelessWidget {
  final List<BingoCard> cards;
  final double cardWidth;

  const CardFan({super.key, required this.cards, required this.cardWidth});

  @override
  Widget build(BuildContext context) {
    final middle = (cards.length - 1) / 2;
    final step = cardWidth * 0.56;
    return ExcludeSemantics(
      child: SizedBox(
        width: cardWidth * 1.3 + step * (cards.length - 1),
        height: cardWidth * 1.75,
        child: Stack(
          alignment: Alignment.center,
          children: [
            for (final (i, card) in cards.indexed)
              Transform.translate(
                offset: Offset(
                  (i - middle) * step,
                  (i - middle) * (i - middle) * cardWidth * 0.045,
                ),
                child: Transform.rotate(
                  angle: (i - middle) * 0.12,
                  child: SizedBox(
                    width: cardWidth,
                    height: cardWidth * 1.45,
                    child: LoteriaCard(card: card, showName: false),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
