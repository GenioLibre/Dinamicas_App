import 'package:flutter/material.dart';

import 'dart:math';

import '../models/bingo_win.dart';
import '../models/card.dart';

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
            child: const Text('Nuevo Juego'),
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
    return Scaffold(
      appBar: AppBar(title: const Text('Bingo - Jugador'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text(
              'Mi Tablero',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: gridSize,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1024 / 1536,
                ),
                itemCount: playerCards.length,
                itemBuilder: (context, index) {
                  final card = playerCards[index];
                  final isMarked = markedCards.contains(index);

                  return GestureDetector(
                    onTap: () => _toggleCard(index),
                    child: Card(
                      color: isMarked
                          ? Theme.of(context).colorScheme.primary
                          : Colors.white,
                      margin: EdgeInsets.zero,
                      elevation: 2,
                      child: Stack(
                        children: [
                          // Imagen de la carta
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              color: Colors.grey[200],
                              child: AspectRatio(
                                aspectRatio: 1024 / 1536,
                                child: Container(
                                  color: Colors.grey[200],
                                  child: Image.asset(
                                    playerCards[index].imagePath,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stack) =>
                                        Center(
                                          child: Icon(
                                            Icons.broken_image,
                                            size: 32,
                                            color: Colors.grey[400],
                                          ),
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Overlay cuando está marcado
                          if (isMarked)
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: Theme.of(context).colorScheme.primary
                                    .withAlpha((0.7 * 255).round()),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                            ),
                          // Nombre de la carta en la parte inferior
                          Positioned(
                            bottom: 4,
                            left: 6,
                            right: 6,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary
                                    .withAlpha((0.45 * 255).round()),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                card.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),

                          // (Número retirado según petición)
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Atrás'),
                  ),
                  ElevatedButton.icon(
                    onPressed: _newGame,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Nuevo Juego'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
