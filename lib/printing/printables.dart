import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../l10n/l10n.dart';
import '../models/card.dart';

/// Tableros al azar de [size] x [size] cartas, sin dos tableros con las mismas cartas.
List<List<BingoCard>> randomBoards(int count, {int size = 4, Random? random}) {
  final rng = random ?? Random();
  final seen = <String>{};
  final boards = <List<BingoCard>>[];
  while (boards.length < count) {
    final board = (List.of(
      bingoCards,
    )..shuffle(rng)).take(size * size).toList();
    final key = (board.map((c) => c.number).toList()..sort()).join(',');
    if (seen.add(key)) boards.add(board);
  }
  return boards;
}

/// PDF con un tablero cuadrado por página.
Future<Uint8List> boardsPdf(
  List<List<BingoCard>> boards,
  PdfPageFormat paper,
  AppLocalizations l10n, {
  void Function(double progress)? onProgress,
}) async {
  final kit = await _PrintKit.load(
    {for (final board in boards) ...board},
    l10n: l10n,
    imageWidth: 460,
    onProgress: onProgress,
  );
  final pdf = kit.document();
  for (final (index, board) in boards.indexed) {
    final size = sqrt(board.length).round();
    pdf.addPage(
      pw.Page(
        pageFormat: paper,
        margin: const pw.EdgeInsets.all(_margin),
        build: (_) => pw.Column(
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(l10n.bingoTitle, style: kit.titleStyle),
                pw.Text(l10n.boardNumber(index + 1), style: kit.nameStyle(12)),
              ],
            ),
            pw.SizedBox(height: 8),
            pw.Expanded(
              child: _grid(
                [
                  for (final card in board)
                    kit.card(card, nameSize: size == 3 ? 16 : 12),
                ],
                columns: size,
                rows: size,
                gap: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
  return pdf.save();
}

/// PDF con todas las cartas para recortar, nueve por página.
Future<Uint8List> allCardsPdf(
  PdfPageFormat paper,
  AppLocalizations l10n, {
  void Function(double progress)? onProgress,
}) async {
  const columns = 3;
  const rows = 3;
  final kit = await _PrintKit.load(
    bingoCards,
    l10n: l10n,
    imageWidth: 640,
    onProgress: onProgress,
  );
  final pdf = kit.document();
  for (var i = 0; i < bingoCards.length; i += columns * rows) {
    final cards = bingoCards.skip(i).take(columns * rows);
    pdf.addPage(
      pw.Page(
        pageFormat: paper,
        margin: const pw.EdgeInsets.all(_margin),
        build: (_) => _grid(
          [for (final card in cards) kit.card(card, nameSize: 15)],
          columns: columns,
          rows: rows,
          gap: 8,
        ),
      ),
    );
  }
  return pdf.save();
}

/// Margen que casi cualquier impresora de casa respeta.
const _margin = 9 * PdfPageFormat.mm;

pw.Widget _grid(
  List<pw.Widget> cells, {
  required int columns,
  required int rows,
  required double gap,
}) {
  return pw.Column(
    children: [
      for (var row = 0; row < rows; row++) ...[
        if (row > 0) pw.SizedBox(height: gap),
        pw.Expanded(
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              for (var column = 0; column < columns; column++) ...[
                if (column > 0) pw.SizedBox(width: gap),
                pw.Expanded(
                  child: row * columns + column < cells.length
                      ? cells[row * columns + column]
                      : pw.SizedBox(),
                ),
              ],
            ],
          ),
        ),
      ],
    ],
  );
}

/// Fuentes e imágenes listas para el PDF. Cada imagen se guarda una sola vez.
class _PrintKit {
  final Map<int, pw.MemoryImage> _images;
  final pw.Font _display;
  final pw.Font _condensed;
  final AppLocalizations _l10n;

  _PrintKit(this._l10n, this._images, this._display, this._condensed);

  static Future<_PrintKit> load(
    Iterable<BingoCard> cards, {
    required AppLocalizations l10n,
    required int imageWidth,
    void Function(double progress)? onProgress,
  }) async {
    Future<pw.Font> font(String name) async => pw.Font.ttf(
      await rootBundle.load('assets/fonts/BricolageGrotesque-$name.ttf'),
    );

    final images = <int, pw.MemoryImage>{};
    for (final card in cards) {
      images[card.number] = pw.MemoryImage(
        await _jpeg(card.imagePath, imageWidth),
      );
      onProgress?.call(images.length / cards.length);
    }
    return _PrintKit(
      l10n,
      images,
      await font('Display'),
      await font('CondensedBold'),
    );
  }

  pw.TextStyle get titleStyle => pw.TextStyle(font: _display, fontSize: 20);

  pw.TextStyle nameStyle(double size) =>
      pw.TextStyle(font: _condensed, fontSize: size);

  pw.Document document() => pw.Document(title: _l10n.appTitle);

  pw.Widget card(BingoCard card, {required double nameSize}) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(4),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey600, width: 0.7),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          pw.Expanded(
            child: pw.Image(_images[card.number]!, fit: pw.BoxFit.cover),
          ),
          pw.SizedBox(
            height: nameSize * 1.7,
            child: pw.Center(
              child: pw.FittedBox(
                fit: pw.BoxFit.scaleDown,
                child: pw.Text(
                  _l10n.cardName(card),
                  style: nameStyle(nameSize),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// El PDF no admite WebP: reduce la pintura y la pasa a JPEG.
Future<Uint8List> _jpeg(String asset, int width) async {
  final data = await rootBundle.load(asset);
  final codec = await ui.instantiateImageCodec(
    data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    targetWidth: width,
  );
  final image = (await codec.getNextFrame()).image;
  final pixels = await image.toByteData();
  final job = (pixels!.buffer.asUint8List(), image.width, image.height);
  image.dispose();
  codec.dispose();
  return compute(_encodeJpeg, job);
}

Uint8List _encodeJpeg((Uint8List, int, int) job) {
  final (pixels, width, height) = job;
  return img.encodeJpg(
    img.Image.fromBytes(
      width: width,
      height: height,
      bytes: pixels.buffer,
      numChannels: 4,
    ),
    quality: 82,
  );
}
