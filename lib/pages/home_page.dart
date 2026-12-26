import 'package:flutter/material.dart';
import '../models/card.dart';
import '../theme.dart';
import '../widgets/loteria_card.dart';
import 'bingo_role_selection.dart';
import 'printables_page.dart';

class GameEntry {
  final String title;
  final String description;
  final List<int> cover; // Números de las cartas de portada
  final Color color;
  final WidgetBuilder? builder; // null: próximamente

  const GameEntry({
    required this.title,
    required this.description,
    required this.cover,
    required this.color,
    this.builder,
  });
}

/// Juegos del menú principal. Para agregar uno, suma una entrada aquí.
final List<GameEntry> games = [
  GameEntry(
    title: 'Bingo Cristiano',
    description: 'Canta las cartas bíblicas y completa tu tablero.',
    cover: [28, 3, 10, 12],
    color: AppColors.chip,
    builder: (_) => const BingoRoleSelection(),
  ),
  const GameEntry(
    title: 'Charada',
    description: 'Actúa la carta sin hablar para que tu equipo la adivine.',
    cover: [4, 5, 33, 26],
    color: AppColors.charades,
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
                    cardWidth: 100,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Dinámicas\nCristianas',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 46,
                    height: 1,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Elige un juego',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 10),
                for (final game in games) _GameTile(game: game),
                const SizedBox(height: 2),
                Material(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
                    leading: const Icon(
                      Icons.print,
                      size: 30,
                      color: AppColors.ink,
                    ),
                    title: const Text(
                      'Imprimibles',
                      style: TextStyle(fontFamily: displayFont, fontSize: 20),
                    ),
                    subtitle: const Text(
                      'Tableros y cartas para jugar en papel.',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrintablesPage()),
                    ),
                  ),
                ),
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
    final builder = game.builder;
    return Card(
      color: game.color,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: builder == null
            ? null
            : () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: builder)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 100,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final card in cardsByNumber(game.cover))
                    Expanded(
                      child: Image.asset(
                        card.imagePath,
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, -0.5),
                        cacheWidth: 400,
                        excludeFromSemantics: true,
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        game.title,
                        style: const TextStyle(
                          fontFamily: displayFont,
                          fontSize: 26,
                          color: Colors.white,
                        ),
                      ),
                      if (builder == null) const _ComingSoon(),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    game.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.25,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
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

class _ComingSoon extends StatelessWidget {
  const _ComingSoon();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Próximamente',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.charades,
        ),
      ),
    );
  }
}
