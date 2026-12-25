import 'package:flutter/material.dart';
import 'dart:math';
import '../models/card.dart';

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
        title: const Text('¡Juego Finalizado!'),
        content: const Text('Se acabaron todas las cartas.'),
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
            child: const Text('Nuevo Juego'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bingo - Narrador'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Información de progreso
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withAlpha((0.1 * 255).round()),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'Cartas Cantadas',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          '${usedCardIndices.length}/${bingoCards.length}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 2,
                      height: 40,
                      color: Colors.grey,
                    ),
                    Column(
                      children: [
                        const Text(
                          'Restantes',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          '${bingoCards.length - usedCardIndices.length}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Carta actual grande
              const Text(
                'Carta Actual',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              AspectRatio(
                aspectRatio: 2 / 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Imagen ocupa todo
                      Image.asset(
                        currentCard.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => const Center(
                          child: Icon(
                            Icons.broken_image,
                            size: 48,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                      // Barra inferior con nombre
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          color: Theme.of(context).colorScheme.primary,
                          child: Text(
                            currentCard.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),


              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: _getNextCard,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Siguiente Carta'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Historial de Cartas',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              cardHistory.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'No hay cartas cantadas aún',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : SizedBox(
  height: 110,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: cardHistory.length,
    itemBuilder: (context, index) {
      final card = cardHistory[index];

      return Container(
        width: 74,
        margin: const EdgeInsets.only(right: 8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            // Imagen: ocupa TODO el espacio disponible
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  card.imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stack) => const Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 20,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),

            // Nombre: altura fija (NO empuja)
            SizedBox(
              height: 18,
              child: Center(
                child: Text(
                  card.name,
                  style: const TextStyle(fontSize: 10),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      );
    },
  ),
),


              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Atrás'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
