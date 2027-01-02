import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../hidden_card/match.dart';
import '../theme.dart';

/// Carta alterada detrás de una rejilla de cuadros.
class HiddenPicture extends StatelessWidget {
  final HiddenRound round;

  /// Cuántos cuadros están abiertos.
  final int opened;

  /// Si el efecto se deshace y se ve la carta como es.
  final bool clear;
  final Duration clearing;

  const HiddenPicture({
    super.key,
    required this.round,
    required this.opened,
    required this.clear,
    required this.clearing,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final open = round.order.take(opened).toSet();
    return AspectRatio(
      aspectRatio: 2 / 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: ColoredBox(
          color: AppColors.purpleDeep,
          child: Stack(
            fit: StackFit.expand,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(end: clear ? 0 : 1),
                duration: still ? Duration.zero : clearing,
                curve: Curves.easeInOut,
                builder: (_, amount, _) => _Twisted(round, amount),
              ),
              Column(
                children: [
                  for (var y = 0; y < HiddenRound.rows; y++)
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var x = 0; x < HiddenRound.columns; x++)
                            Expanded(
                              child: _Tile(
                                open: open.contains(
                                  y * HiddenRound.columns + x,
                                ),
                                still: still,
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final bool open;
  final bool still;

  const _Tile({required this.open, required this.still});

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: open ? 0 : 1,
    duration: still ? Duration.zero : const Duration(milliseconds: 350),
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.purple,
        border: Border.all(color: AppColors.purpleDeep, width: 0.5),
      ),
    ),
  );
}

/// La imagen con su efecto; [amount] va de 1, alterada, a 0, como es.
class _Twisted extends StatelessWidget {
  final HiddenRound round;
  final double amount;

  const _Twisted(this.round, this.amount);

  @override
  Widget build(BuildContext context) {
    final image = AssetImage(round.card.imagePath);
    final force = round.strength * amount;
    final plain = Image(
      image: image,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      excludeFromSemantics: true,
    );
    return LayoutBuilder(
      builder: (context, box) {
        final sigma = box.maxWidth * 0.06 * force;
        final Widget altered = switch (round.effect) {
          HiddenEffect.none => plain,
          HiddenEffect.blur => ImageFiltered(
            enabled: sigma > 0.1,
            imageFilter: ui.ImageFilter.blur(
              sigmaX: sigma,
              sigmaY: sigma,
              tileMode: TileMode.clamp,
            ),
            child: plain,
          ),
          HiddenEffect.zoom => Transform.scale(
            scale: 1 + 2.2 * force,
            alignment: Alignment(round.focusX, round.focusY),
            child: plain,
          ),
          HiddenEffect.negative => ColorFiltered(
            colorFilter: ColorFilter.matrix(_negative(amount)),
            child: plain,
          ),
          HiddenEffect.swirl => _Swirl(image: image, angle: 3.4 * force),
        };
        return Transform.rotate(
          angle: round.upsideDown ? pi * amount : 0,
          child: altered,
        );
      },
    );
  }

  /// Invierte los colores; con 0 quedan igual.
  static List<double> _negative(double amount) {
    final keep = 1 - 2 * amount;
    final add = 255 * amount;
    return [
      keep, 0, 0, 0, add, //
      0, keep, 0, 0, add,
      0, 0, keep, 0, add,
      0, 0, 0, 1, 0,
    ];
  }
}

/// La imagen girada en remolino alrededor del centro.
class _Swirl extends StatefulWidget {
  final ImageProvider image;
  final double angle;

  const _Swirl({required this.image, required this.angle});

  @override
  State<_Swirl> createState() => _SwirlState();
}

class _SwirlState extends State<_Swirl> {
  ImageStream? _stream;
  ImageInfo? _info;
  late final _listener = ImageStreamListener((info, _) {
    setState(() {
      _info?.dispose();
      _info = info;
    });
  });

  void _listen() {
    final stream = widget.image.resolve(createLocalImageConfiguration(context));
    if (stream.key == _stream?.key) return;
    _stream?.removeListener(_listener);
    _stream = stream..addListener(_listener);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _listen();
  }

  @override
  void didUpdateWidget(_Swirl old) {
    super.didUpdateWidget(old);
    if (old.image != widget.image) _listen();
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    _info?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _info == null ? null : _SwirlPainter(_info!.image, widget.angle),
  );
}

class _SwirlPainter extends CustomPainter {
  static const _columns = 32;
  static const _rows = 48;

  final ui.Image image;
  final double angle;

  const _SwirlPainter(this.image, this.angle);

  @override
  void paint(Canvas canvas, Size size) {
    final points = <Offset>[];
    final texture = <Offset>[];
    final center = size.center(Offset.zero);
    final radius = size.height * 0.5;
    for (var y = 0; y <= _rows; y++) {
      for (var x = 0; x <= _columns; x++) {
        final point = Offset(
          size.width * x / _columns,
          size.height * y / _rows,
        );
        final from = point - center;
        final turn = angle * pow(max(0, 1 - from.distance / radius), 1.3);
        final source = Offset(
          center.dx + from.dx * cos(turn) - from.dy * sin(turn),
          center.dy + from.dx * sin(turn) + from.dy * cos(turn),
        );
        points.add(point);
        texture.add(
          Offset(
            source.dx / size.width * image.width,
            source.dy / size.height * image.height,
          ),
        );
      }
    }
    const row = _columns + 1;
    final corners = <int>[
      for (var y = 0; y < _rows; y++)
        for (var x = 0; x < _columns; x++) ...[
          y * row + x,
          y * row + x + 1,
          (y + 1) * row + x,
          y * row + x + 1,
          (y + 1) * row + x + 1,
          (y + 1) * row + x,
        ],
    ];
    final shader = ui.ImageShader(
      image,
      TileMode.mirror,
      TileMode.mirror,
      Matrix4.identity().storage,
      filterQuality: FilterQuality.medium,
    );
    canvas.drawVertices(
      ui.Vertices(
        VertexMode.triangles,
        points,
        textureCoordinates: texture,
        indices: corners,
      ),
      BlendMode.srcOver,
      Paint()..shader = shader,
    );
  }

  @override
  bool shouldRepaint(_SwirlPainter old) =>
      old.angle != angle || old.image != image;
}
