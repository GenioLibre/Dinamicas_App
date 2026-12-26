import 'package:flutter/material.dart';
import 'dart:math';
import '../models/card.dart';
import '../theme.dart';
import '../widgets/loteria_card.dart';

class NarratorPage extends StatefulWidget {
  const NarratorPage({super.key});

  @override
  State<NarratorPage> createState() => _NarratorPageState();
}

class _NarratorPageState extends State<NarratorPage> {
  late BingoCard currentCard;
  late Set<int> usedCardIndices;
  late List<BingoCard> cardHistory;

  @override
  void initState() {
    super.initState();
    usedCardIndices = {};
    cardHistory = [];
    _getNextCard();
  }

  void _getNextCard() {
    if (usedCardIndices.length >= bingoCards.length) {
      _showGameOverDialog();
      return;
    }

    int randomIndex;
    do {
      randomIndex = Random().nextInt(bingoCards.length);
    } while (usedCardIndices.contains(randomIndex));

    setState(() {
      usedCardIndices.add(randomIndex);
      currentCard = bingoCards[randomIndex];
      cardHistory.insert(0, currentCard);
    });
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¡Fin del juego!'),
        content: const Text('Ya salieron todas las cartas.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                usedCardIndices.clear();
                cardHistory.clear();
                _getNextCard();
              });
            },
            child: const Text('Nuevo juego'),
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
        title: Text('Carta ${usedCardIndices.length} de ${bingoCards.length}'),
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
                        height: (box.maxHeight - _historyHeight).clamp(280.0, 900.0),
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
                  child: const Text('Siguiente carta'),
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
                  ? 'Aquí verás las cartas que ya salieron'
                  : 'Ya salieron',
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
