import 'package:flutter/material.dart';
import '../models/card.dart';
import '../theme.dart';
import '../widgets/loteria_card.dart';
import 'bingo_role_selection.dart';

class GameEntry {
  final String title;
  final String description;
  final List<int> cover; // Números de las cartas de portada
  final WidgetBuilder builder;

  const GameEntry({
    required this.title,
    required this.description,
    required this.cover,
    required this.builder,
  });
}

/// Juegos del menú principal. Para agregar uno, suma una entrada aquí.
final List<GameEntry> games = [
  GameEntry(
    title: 'Bingo Cristiano',
    description: 'Canta las cartas bíblicas y completa tu tablero.',
    cover: [28, 3, 10, 12],
    builder: (_) => const BingoRoleSelection(),
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: CardFan(
                    cards: cardsByNumber([47, 2, 1, 9, 26]),
                    cardWidth: 112,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Cartas\nCristianas',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 46,
                    height: 1.02,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Elige un juego',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                for (final game in games) _GameTile(game: game),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GameTile extends StatelessWidget {
  final GameEntry game;

  const _GameTile({required this.game});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: game.builder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 112,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final card in cardsByNumber(game.cover))
                    Expanded(
                      child: Image.asset(
                        card.imagePath,
                        fit: BoxFit.cover,
                        cacheWidth: 400,
                        excludeFromSemantics: true,
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    style: const TextStyle(fontFamily: displayFont, fontSize: 24),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    game.description,
                    style: const TextStyle(
                      fontSize: 18,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
