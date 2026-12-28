import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../l10n/l10n.dart';
import '../models/card.dart';
import '../printing/printables.dart';
import '../theme.dart';
import '../widgets/loteria_card.dart';

typedef PdfBuilder =
    Future<Uint8List> Function(
      PdfPageFormat paper,
      void Function(double) onProgress,
    );

class PrintablesPage extends StatefulWidget {
  const PrintablesPage({super.key});

  @override
  State<PrintablesPage> createState() => _PrintablesPageState();
}

class _PrintablesPageState extends State<PrintablesPage> {
  static const _maxBoards = 50;

  PdfPageFormat _paper = PdfPageFormat.a4;
  int _boards = 10;
  int _size = 4;
  double? _progress; // null: nada en marcha

  Future<void> _run(
    String name,
    PdfBuilder build, {
    required bool share,
  }) async {
    setState(() => _progress = 0);
    try {
      final paper = _paper;
      final bytes = await build(paper, (p) {
        if (mounted) setState(() => _progress = p);
      });
      if (!mounted) return;
      if (share) {
        await Printing.sharePdf(bytes: bytes, filename: '$name.pdf');
      } else {
        await Printing.layoutPdf(
          name: name,
          format: paper,
          onLayout: (_) => bytes,
        );
      }
    } catch (error) {
      debugPrint('Imprimibles: $error');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.pdfError)));
      }
    } finally {
      if (mounted) setState(() => _progress = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final busy = _progress != null;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.printablesTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                SizedBox(
                  height: 4,
                  child: busy
                      ? LinearProgressIndicator(value: _progress)
                      : null,
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    children: [
                      SegmentedButton<PdfPageFormat>(
                        segments: [
                          ButtonSegment(
                            value: PdfPageFormat.a4,
                            label: Text(context.l10n.paperA4),
                          ),
                          ButtonSegment(
                            value: PdfPageFormat.letter,
                            label: Text(context.l10n.paperLetter),
                          ),
                        ],
                        selected: {_paper},
                        onSelectionChanged: busy
                            ? null
                            : (value) => setState(() => _paper = value.first),
                      ),
                      const SizedBox(height: 16),
                      _PrintTile(
                        title: context.l10n.boards,
                        description: context.l10n.boardsDescription(
                          _size * _size,
                        ),
                        cover: const [28, 24, 37, 12],
                        busy: busy,
                        onPrint: () => _printBoards(share: false),
                        onShare: () => _printBoards(share: true),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12),
                            SegmentedButton<int>(
                              showSelectedIcon: false,
                              segments: [
                                for (final size in const [3, 4])
                                  ButtonSegment(
                                    value: size,
                                    label: Text('$size × $size'),
                                  ),
                              ],
                              selected: {_size},
                              onSelectionChanged: busy
                                  ? null
                                  : (v) => setState(() => _size = v.first),
                            ),
                            _BoardCounter(
                              value: _boards,
                              max: _maxBoards,
                              onChanged: busy
                                  ? null
                                  : (v) => setState(() => _boards = v),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _PrintTile(
                        title: context.l10n.allCards,
                        description: context.l10n.allCardsDescription(
                          bingoCards.length,
                          (bingoCards.length / 9).ceil(),
                        ),
                        cover: const [3, 1, 19, 10],
                        busy: busy,
                        onPrint: () => _printCards(share: false),
                        onShare: () => _printCards(share: true),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _printBoards({required bool share}) => _run(
    context.l10n.boardsFile,
    (paper, progress) => boardsPdf(
      randomBoards(_boards, size: _size),
      paper,
      context.l10n,
      onProgress: progress,
    ),
    share: share,
  );

  Future<void> _printCards({required bool share}) => _run(
    context.l10n.cardsFile,
    (paper, progress) => allCardsPdf(paper, context.l10n, onProgress: progress),
    share: share,
  );
}

class _PrintTile extends StatelessWidget {
  final String title;
  final String description;
  final List<int> cover;
  final bool busy;
  final VoidCallback onPrint;
  final VoidCallback onShare;
  final Widget? child;

  const _PrintTile({
    required this.title,
    required this.description,
    required this.cover,
    required this.busy,
    required this.onPrint,
    required this.onShare,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 108,
            child: Row(
              spacing: 8,
              children: [
                for (final card in cardsByNumber(cover))
                  Expanded(child: LoteriaCard(card: card, showName: false)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(fontFamily: displayFont, fontSize: 24),
          ),
          const SizedBox(height: 2),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              height: 1.25,
              fontWeight: FontWeight.w500,
              color: AppColors.inkSoft,
            ),
          ),
          ?child,
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: busy ? null : onPrint,
                icon: const Icon(Icons.print),
                label: Text(context.l10n.print),
              ),
              TextButton.icon(
                onPressed: busy ? null : onShare,
                icon: const Icon(Icons.share),
                label: Text(context.l10n.sharePdf),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BoardCounter extends StatelessWidget {
  final int value;
  final int max;
  final ValueChanged<int>? onChanged;

  const _BoardCounter({
    required this.value,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.l10n.boardCount(value),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
          ),
          IconButton.outlined(
            tooltip: context.l10n.fewerBoards,
            onPressed: onChanged == null || value <= 1
                ? null
                : () => onChanged(value - 1),
            icon: const Icon(Icons.remove),
          ),
          const SizedBox(width: 8),
          IconButton.outlined(
            tooltip: context.l10n.moreBoards,
            onPressed: onChanged == null || value >= max
                ? null
                : () => onChanged(value + 1),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
