import 'package:flutter/material.dart';

import 'dart:math';

import '../models/bingo_win.dart';
import '../models/card.dart';
import '../theme.dart';
import '../widgets/loteria_card.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late List<BingoCard> playerCards;
  late Set<int> markedCards;
  int gridSize = 4; // 4x4 = 16 cartas

  @override
  void initState() {
    super.initState();
    _generatePlayerCards();
    markedCards = {};
  }

  void _generatePlayerCards() {
    // Seleccionar cartas aleatorias para el jugador
    final random = Random();
    final shuffled = List<BingoCard>.from(bingoCards)..shuffle(random);
    playerCards = shuffled.take(gridSize * gridSize).toList();
  }

  void _toggleCard(int index) {
    setState(() {
      if (markedCards.contains(index)) {
        markedCards.remove(index);
      } else {
        markedCards.add(index);
      }
    });

    final wins = winsAt(index, markedCards, gridSize);
    if (wins.isNotEmpty) _showWinDialog(wins);
  }

  void _newGame() {
    setState(() {
      markedCards.clear();
      _generatePlayerCards();
    });
  }

  void _showWinDialog(Set<BingoWin> wins) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          wins.map((w) => w.title).toSet().join(' '),
          textAlign: TextAlign.center,
        ),
        content: Text(
          wins.map((w) => w.message).join('\n'),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _newGame();
            },
            child: const Text('Nuevo juego'),
          ),
          if (!wins.contains(BingoWin.full))
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Seguir jugando'),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final winning = winningCells(markedCards, gridSize);
    return Scaffold(
      appBar: AppBar(title: const Text('Mi tablero')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 12),
              child: Column(
                children: [
                  Expanded(child: _buildBoard(winning)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${markedCards.length} de ${playerCards.length} marcadas',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: _newGame,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Nuevo juego'),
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
              color: AppColors.tableDeep,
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
