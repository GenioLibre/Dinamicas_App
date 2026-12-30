import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/card.dart';
import '../theme.dart';
import '../widgets/loteria_card.dart';
import '../widgets/how_to_play.dart';
import 'narrator_page.dart';
import 'player_page.dart';

class BingoRoleSelection extends StatelessWidget {
  const BingoRoleSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.bingoTitle),
        actions: [
          HowToPlayButton(
            id: 'bingo',
            title: context.l10n.bingoTitle,
            steps: context.l10n.bingoSteps,
            goal: context.l10n.bingoGoal,
            tip: context.l10n.bingoTip,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Text(
                  context.l10n.howToPlay,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 20),
                _RoleTile(
                  title: context.l10n.player,
                  description: context.l10n.playerDescription,
                  picture: const _MiniBoard(),
                  page: (_) => const PlayerPage(),
                ),
                const SizedBox(height: 16),
                _RoleTile(
                  title: context.l10n.moderator,
                  description: context.l10n.moderatorDescription,
                  picture: CardFan(
                    cards: cardsByNumber([53, 19, 16]),
                    cardWidth: 92,
                  ),
                  page: (_) => const NarratorPage(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleTile extends StatelessWidget {
  final String title;
  final String description;
  final Widget picture;
  final WidgetBuilder page;

  const _RoleTile({
    required this.title,
    required this.description,
    required this.picture,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            Navigator.of(context).push(MaterialPageRoute(builder: page)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
          child: Column(
            children: [
              SizedBox(height: 168, child: FittedBox(child: picture)),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: displayFont,
                  fontSize: 28,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.inkSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Muestra de un tablero con cartas marcadas.
class _MiniBoard extends StatelessWidget {
  const _MiniBoard();

  @override
  Widget build(BuildContext context) {
    final cards = cardsByNumber([28, 24, 37, 12, 23, 10, 50, 3]);
    return ExcludeSemantics(
      child: SizedBox(
        width: 290,
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final (i, card) in cards.indexed)
              SizedBox(
                width: 68,
                height: 84,
                child: LoteriaCard(card: card, showName: false, marked: i < 3),
              ),
          ],
        ),
      ),
    );
  }
}
