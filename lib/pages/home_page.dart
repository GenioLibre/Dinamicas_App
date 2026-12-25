import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/game.dart';
import '../widgets/user_card.dart';
import '../widgets/game_list_item.dart';
import 'bingo_role_selection.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Usuario de ejemplo
  late User currentUser;

  // Lista de juegos de ejemplo
  late List<Game> games;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    // Datos del usuario de ejemplo
    currentUser = User(
      id: '1',
      name: 'Juan Pérez',
      email: 'juan@example.com',
      totalGames: 15,
      gamesWon: 10,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    );

    // Juegos: solo Bingo Cristiano
    games = [
      Game(
        id: '1',
        title: 'Bingo Cristiano',
        description: '''Bingo Cristiano es una versión del bingo tradicional mexicano
con cartas que muestran números y referencias bíblicas. Cada carta
puede incluir una imagen o pasaje breve; el narrador canta o muestra
las cartas y los jugadores marcan su tablero para completar líneas.''',
        type: GameType.twoPlayers,
        status: GameStatus.inProgress,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        startedAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cartas Cristianas'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tarjeta del usuario
              UserCard(user: currentUser),
              const SizedBox(height: 32),

              // Sección de juegos
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mis Juegos',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      // TODO: Navegar a ver todos los juegos
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Ver todo'),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Lista de juegos
              if (games.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Column(
                      children: [
                        Icon(Icons.games, size: 48, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'No hay juegos disponibles',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: games.length,
                  itemBuilder: (context, index) {
                    return GameListItem(
                      game: games[index],
                      onTap: () {
                        // Si es el juego Bingo Cristiano, ir a selección de rol
                        if (games[index].id == '1') {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const BingoRoleSelection(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Abriendo: ${games[index].title}'),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
