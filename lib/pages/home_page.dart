import 'package:flutter/material.dart';
import 'bingo_role_selection.dart';

class GameEntry {
  final String title;
  final String description;
  final IconData icon;
  final WidgetBuilder builder;

  const GameEntry({
    required this.title,
    required this.description,
    required this.icon,
    required this.builder,
  });
}

/// Juegos del menú principal. Para agregar uno, suma una entrada aquí.
final List<GameEntry> games = [
  GameEntry(
    title: 'Bingo Cristiano',
    description: 'Canta las cartas bíblicas y completa tu tablero.',
    icon: Icons.grid_on,
    builder: (_) => const BingoRoleSelection(),
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cartas Cristianas'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Elige un juego',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            for (final game in games) _GameTile(game: game),
          ],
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
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          child: Icon(game.icon, size: 28),
        ),
        title: Text(
          game.title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(game.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: game.builder),
        ),
      ),
    );
  }
}
