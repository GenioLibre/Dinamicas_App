import 'package:flutter/material.dart';

import 'dart:math';

import '../l10n/l10n.dart';
import '../models/bingo_win.dart';
import '../models/card.dart';
import '../models/saved_game.dart';
import '../sounds.dart';
import '../theme.dart';
import '../widgets/confirm_new_game.dart';
import '../widgets/loteria_card.dart';
import 'card_review_page.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late List<BingoCard> playerCards;
  late Set<int> markedCards;
  int gridSize = 4;

  static const _sizes = [3, 4];

  @override
  void initState() {
    super.initState();
    playerCards = cardsByNumber(SavedGame.board);
    markedCards = SavedGame.marked.toSet();
    // El tamaño guardado se sabe por la cantidad de cartas.
    for (final size in _sizes) {
      if (playerCards.length == size * size) {
        gridSize = size;
        return;
      }
    }
    _dealBoard();
  }

  void _dealBoard() {
    playerCards = (List.of(
      bingoCards,
    )..shuffle()).take(gridSize * gridSize).toList();
    markedCards = {};
    SavedGame.board = [for (final card in playerCards) card.number];
    SavedGame.marked = [];
  }

  void _toggleCard(int index) {
    setState(() {
      if (markedCards.contains(index)) {
        markedCards.remove(index);
      } else {
        markedCards.add(index);
      }
    });
    SavedGame.marked = markedCards.toList();

    final wins = winsAt(index, markedCards, gridSize);
    // Una línea solo se resalta en el tablero.
    if (wins.contains(BingoWin.full)) {
      playSound(Sound.win);
      _showBingo();
    }
  }

  void _newGame() => setState(_dealBoard);

  /// Reparte otro tablero, de [size] si se indica. Pregunta si hay marcas.
  Future<void> _askNewGame({int? size}) async {
    final confirmed =
        markedCards.isEmpty ||
        await confirmNewGame(context, context.l10n.eraseMarks);
    if (!confirmed || !mounted) return;
    setState(() {
      gridSize = size ?? gridSize;
      _dealBoard();
    });
  }

  /// Muestra las cartas de las líneas completas, o todas si se llenó.
  void _review() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CardReviewPage(
          title: context.l10n.review,
          help: context.l10n.reviewHelp,
          cards: [
            for (final i in winningCells(markedCards, gridSize)) playerCards[i],
          ],
        ),
      ),
    );
  }

  void _showBingo() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.winFull, textAlign: TextAlign.center),
        content: Text(context.l10n.winFullMessage, textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _newGame();
            },
            child: Text(context.l10n.newGame),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              _review();
            },
            child: Text(context.l10n.review),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final winning = winningCells(markedCards, gridSize);
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.myBoard),
        actions: [
          if (winning.isNotEmpty)
            TextButton(onPressed: _review, child: Text(context.l10n.review)),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 12),
              child: Column(
                children: [
                  SegmentedButton<int>(
                    showSelectedIcon: false,
                    segments: [
                      for (final size in _sizes)
                        ButtonSegment(
                          value: size,
                          label: Text('$size × $size'),
                        ),
                    ],
                    selected: {gridSize},
                    onSelectionChanged: (value) =>
                        _askNewGame(size: value.first),
                  ),
                  const SizedBox(height: 8),
                  Expanded(child: _buildBoard(winning)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.l10n.markedCount(
                            markedCards.length,
                            playerCards.length,
                          ),
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: () => _askNewGame(),
                        icon: const Icon(Icons.refresh),
                        label: Text(context.l10n.newGame),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBoard(Set<int> winning) {
    const gap = 6.0;
    const padding = 8.0;
    return LayoutBuilder(
      builder: (context, box) {
        final gaps = gap * (gridSize - 1) + padding * 2;
        final width = (box.maxWidth - gaps) / gridSize;
        final height = max(1.0, (box.maxHeight - gaps) / gridSize);
        // Llena la pantalla; si es muy baja, el tablero hace scroll.
        final ratio = (width / height).clamp(0.54, 0.78);
        return Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: GridView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.all(padding),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridSize,
                crossAxisSpacing: gap,
                mainAxisSpacing: gap,
                childAspectRatio: ratio,
              ),
              itemCount: playerCards.length,
              itemBuilder: (context, index) {
                final marked = markedCards.contains(index);
                return Semantics(
                  button: true,
                  selected: marked,
                  child: GestureDetector(
                    onTap: () => _toggleCard(index),
                    child: LoteriaCard(
                      card: playerCards[index],
                      nameSize: gridSize == 3 ? 17 : 13.5,
                      marked: marked,
                      winning: winning.contains(index),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
