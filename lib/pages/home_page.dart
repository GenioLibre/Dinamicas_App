import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/card.dart';
import '../models/covers.dart';
import '../models/saved_game.dart';
import '../theme.dart';
import '../widgets/ad_space.dart';
import '../widgets/loteria_card.dart';
import '../widgets/language_button.dart';
import '../widgets/sound_button.dart';
import 'bingo_role_selection.dart';
import 'charades_setup_page.dart';
import 'hidden_setup_page.dart';
import 'impostor_setup_page.dart';
import 'memory_setup_page.dart';
import 'printables_page.dart';
import 'privacy_page.dart';
import 'unscramble_setup_page.dart';

class GameEntry {
  final String title;
  final String description;

  /// Nombre fijo del juego: su portada en assets/portadas/, sin extensión,
  /// y su marca de favorito.
  final String id;
  final List<int> cover; // Cartas que se ven si no hay portada
  final Color color;
  final Color onColor;
  final WidgetBuilder builder;

  const GameEntry({
    required this.title,
    required this.description,
    required this.id,
    required this.cover,
    required this.color,
    required this.onColor,
    required this.builder,
  });
}

/// Juegos del menú principal. Para agregar uno, suma una entrada aquí.
List<GameEntry> gamesOf(AppLocalizations l10n) => [
  GameEntry(
    title: l10n.bingoTitle,
    description: l10n.bingoDescription,
    id: 'bingo',
    cover: [28, 3, 10, 12],
    color: AppColors.purple,
    onColor: Colors.white,
    builder: (_) => const BingoRoleSelection(),
  ),
  GameEntry(
    title: l10n.hiddenTitle,
    description: l10n.hiddenDescription,
    id: 'oculta',
    cover: [43, 41, 53, 57],
    color: AppColors.lilac,
    onColor: AppColors.onGold,
    builder: (_) => const HiddenSetupPage(),
  ),
  GameEntry(
    title: l10n.memoryTitle,
    description: l10n.memoryDescription,
    id: 'memoria',
    cover: [3, 43, 3, 2],
    color: AppColors.purpleDeep,
    onColor: Colors.white,
    builder: (_) => const MemorySetupPage(),
  ),
  GameEntry(
    title: l10n.charadesTitle,
    description: l10n.charadesDescription,
    id: 'charada',
    cover: [4, 5, 33, 26],
    color: AppColors.gold,
    onColor: AppColors.onGold,
    builder: (_) => const CharadesSetupPage(),
  ),
  GameEntry(
    title: l10n.unscrambleTitle,
    description: l10n.unscrambleDescription,
    id: 'descifralo',
    cover: [54, 22, 46, 17],
    color: AppColors.lilac,
    onColor: AppColors.onGold,
    builder: (_) => const UnscrambleSetupPage(),
  ),
  GameEntry(
    title: l10n.impostorTitle,
    description: l10n.impostorDescription,
    id: 'impostor',
    cover: [44, 14, 50, 49],
    color: AppColors.purpleDeep,
    onColor: Colors.white,
    builder: (_) => const ImpostorSetupPage(),
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<String> _favorites = SavedGame.favorites;

  void _toggleFavorite(String id) {
    setState(() {
      _favorites = _favorites.contains(id)
          ? [..._favorites.where((other) => other != id)]
          : [..._favorites, id];
    });
    SavedGame.favorites = _favorites;
  }

  /// Los favoritos primero, en el orden en que se agregaron.
  List<Widget> _games() {
    final l10n = context.l10n;
    final games = {for (final game in gamesOf(l10n)) game.id: game};
    final favorites = [for (final id in _favorites) ?games.remove(id)];
    return [
      if (favorites.isNotEmpty) ...[
        _heading(l10n.favorites),
        for (final game in favorites) _tile(game, favorite: true),
        const SizedBox(height: 10),
      ],
      if (games.isNotEmpty) ...[
        _heading(favorites.isEmpty ? l10n.chooseGame : l10n.moreGames),
        for (final game in games.values) _tile(game, favorite: false),
      ],
    ];
  }

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
      ),
    ),
  );

  Widget _tile(GameEntry game, {required bool favorite}) => _GameTile(
    key: ValueKey(game.id),
    game: game,
    favorite: favorite,
    onFavorite: () => _toggleFavorite(game.id),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AdSpace(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [SoundButton(), LanguageButton()],
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: CardFan(
                    cards: cardsByNumber([47, 2, 1, 9, 26]),
                    cardWidth: 100,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.homeTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 46,
                    height: 1,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 24),
                ..._games(),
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
                    title: Text(
                      context.l10n.printablesTitle,
                      style: TextStyle(fontFamily: displayFont, fontSize: 20),
                    ),
                    subtitle: Text(
                      context.l10n.printablesDescription,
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
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyPage()),
                    ),
                    child: Text(context.l10n.privacyTitle),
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
  final bool favorite;
  final VoidCallback onFavorite;

  const _GameTile({
    super.key,
    required this.game,
    required this.favorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: game.color,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: game.builder)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 100, child: _picture()),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 6, 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          game.title,
                          style: TextStyle(
                            fontFamily: displayFont,
                            fontSize: 26,
                            color: game.onColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          game.description,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.25,
                            fontWeight: FontWeight.w500,
                            color: game.onColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: favorite
                        ? context.l10n.removeFavorite
                        : context.l10n.addFavorite,
                    onPressed: onFavorite,
                    iconSize: 30,
                    color: game.onColor,
                    icon: Icon(favorite ? Icons.star : Icons.star_border),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _picture() {
    final image = Covers.of(game.id);
    if (image != null) {
      return Image.asset(
        image,
        fit: BoxFit.cover,
        cacheWidth: 1680,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => _cards(),
      );
    }
    return _cards();
  }

  Widget _cards() => Row(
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
  );
}
