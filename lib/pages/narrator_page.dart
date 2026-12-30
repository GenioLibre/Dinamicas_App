import 'package:flutter/material.dart';
import 'dart:math';
import '../l10n/l10n.dart';
import '../models/card.dart';
import '../models/saved_game.dart';
import '../theme.dart';
import '../widgets/confirm_new_game.dart';
import '../widgets/loteria_card.dart';
import 'card_review_page.dart';

class NarratorPage extends StatefulWidget {
  const NarratorPage({super.key});

  @override
  State<NarratorPage> createState() => _NarratorPageState();
}

class _NarratorPageState extends State<NarratorPage> {
  /// Cartas que ya salieron, la más reciente primero.
  late List<BingoCard> cardHistory;

  BingoCard get currentCard => cardHistory.first;

  @override
  void initState() {
    super.initState();
    cardHistory = cardsByNumber(SavedGame.drawn);
    if (cardHistory.isEmpty) _drawCard();
  }

  void _drawCard() {
    final left = bingoCards.where((c) => !cardHistory.contains(c)).toList();
    cardHistory.insert(0, left[Random().nextInt(left.length)]);
    SavedGame.drawn = [for (final card in cardHistory) card.number];
  }

  void _getNextCard() {
    if (cardHistory.length >= bingoCards.length) {
      _showGameOverDialog();
      return;
    }
    setState(_drawCard);
  }

  void _newGame() {
    setState(() {
      cardHistory.clear();
      _drawCard();
    });
  }

  Future<void> _askNewGame() async {
    final confirmed = await confirmNewGame(context, context.l10n.eraseHistory);
    if (confirmed && mounted) _newGame();
  }

  void _review() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CardReviewPage(
          title: context.l10n.drawnCards(cardHistory.length),
          help: context.l10n.drawnCardsHelp,
          cards: cardHistory,
          onNewGame: _askNewGame,
        ),
      ),
    );
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.gameOver),
        content: Text(context.l10n.allCardsDrawn),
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
    final still = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.cardCount(cardHistory.length, bingoCards.length),
        ),
        actions: [
          IconButton(
            tooltip: context.l10n.newGame,
            onPressed: _askNewGame,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: (box.maxHeight - _historyHeight).clamp(
                          280.0,
                          900.0,
                        ),
                        padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
                        child: AspectRatio(
                          aspectRatio: 0.61,
                          child: AnimatedSwitcher(
                            duration: still
                                ? Duration.zero
                                : const Duration(milliseconds: 380),
                            switchInCurve: Curves.easeOutCubic,
                            transitionBuilder: _dealCard,
                            child: LoteriaCard(
                              key: ValueKey(currentCard.number),
                              card: currentCard,
                              nameSize: 28,
                              nameLines: 1,
                            ),
                          ),
                        ),
                      ),
                      _buildHistory(),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: FilledButton(
                  onPressed: _getNextCard,
                  child: Text(context.l10n.nextCard),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: TextButton(
                  onPressed: _review,
                  child: Text(context.l10n.endGame),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _historyHeight = 146.0;

  /// La carta nueva cae sobre la mesa, encima de la anterior.
  Widget _dealCard(Widget child, Animation<double> animation) {
    return SlideTransition(
      position: Tween(
        begin: const Offset(0.9, -0.3),
        end: Offset.zero,
      ).animate(animation),
      child: RotationTransition(
        turns: Tween(begin: 0.06, end: 0.0).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  Widget _buildHistory() {
    final previous = cardHistory.skip(1).toList();
    return SizedBox(
      height: _historyHeight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              previous.isEmpty
                  ? context.l10n.historyEmpty
                  : context.l10n.history,
              textScaler: MediaQuery.textScalerOf(
                context,
              ).clamp(maxScaleFactor: 1.2),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.ink,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              itemCount: previous.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) => SizedBox(
                width: 74,
                child: LoteriaCard(card: previous[index], nameSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
