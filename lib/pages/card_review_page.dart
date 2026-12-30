import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/card.dart';
import '../theme.dart';
import '../widgets/game_body.dart';
import '../widgets/loteria_card.dart';

/// Cartas en orden alfabético, para comprobar un tablero.
/// Al tocar una queda marcada como revisada.
class CardReviewPage extends StatefulWidget {
  final String title;
  final String help;
  final List<BingoCard> cards;

  /// Si se da, se ofrece empezar otro juego.
  final VoidCallback? onNewGame;

  const CardReviewPage({
    super.key,
    required this.title,
    required this.help,
    required this.cards,
    this.onNewGame,
  });

  @override
  State<CardReviewPage> createState() => _CardReviewPageState();
}

class _CardReviewPageState extends State<CardReviewPage> {
  final Set<BingoCard> _checked = {};

  static final _article = RegExp(r'^(el|la|los|las|the|os|as|o|a) ');

  /// Nombre sin artículo ni acentos, para ordenar.
  static String _sortKey(String name) {
    const from = 'áàâãéêíóôõúüçñ';
    const to = 'aaaaeeiooouucn';
    return name.toLowerCase().replaceFirst(_article, '').split('').map((c) {
      final i = from.indexOf(c);
      return i < 0 ? c : to[i];
    }).join();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keys = {
      for (final card in widget.cards) card: _sortKey(l10n.cardName(card)),
    };
    final cards = [...widget.cards]
      ..sort((a, b) => keys[a]!.compareTo(keys[b]!));
    final onNewGame = widget.onNewGame;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: GameBody(
        button: FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(onNewGame == null ? l10n.backToBoard : l10n.keepPlaying),
        ),
        secondary: onNewGame == null
            ? null
            : TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  onNewGame();
                },
                child: Text(l10n.newGame),
              ),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              sliver: SliverToBoxAdapter(
                child: Text(
                  widget.help,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkSoft,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.62,
                ),
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  final card = cards[index];
                  final checked = _checked.contains(card);
                  return Semantics(
                    button: true,
                    selected: checked,
                    child: GestureDetector(
                      onTap: () => setState(
                        () => checked
                            ? _checked.remove(card)
                            : _checked.add(card),
                      ),
                      child: LoteriaCard(card: card, marked: checked),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
