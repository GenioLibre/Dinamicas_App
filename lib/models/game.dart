enum GameStatus {
  waiting,
  inProgress,
  completed,
}

enum GameType {
  twoPlayers,
  multiplayer,
  ai,
}

class Game {
  final String id;
  final String title;
  final String description;
  final GameType type;
  final GameStatus status;
  final int? opponentCount;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final bool isWon;

  Game({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    this.opponentCount,
    required this.createdAt,
    this.startedAt,
    this.endedAt,
    this.isWon = false,
  });

  // Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.toString(),
      'status': status.toString(),
      'opponentCount': opponentCount,
      'createdAt': createdAt.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'endedAt': endedAt?.toIso8601String(),
      'isWon': isWon,
    };
  }

  // Crear desde JSON
  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: GameType.values.firstWhere(
        (type) => type.toString() == json['type'],
        orElse: () => GameType.twoPlayers,
      ),
      status: GameStatus.values.firstWhere(
        (status) => status.toString() == json['status'],
        orElse: () => GameStatus.waiting,
      ),
      opponentCount: json['opponentCount'] as int?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      startedAt: json['startedAt'] != null
          ? DateTime.parse(json['startedAt'] as String)
          : null,
      endedAt:
          json['endedAt'] != null ? DateTime.parse(json['endedAt'] as String) : null,
      isWon: json['isWon'] as bool? ?? false,
    );
  }

  // Obtener icono basado en el tipo de juego
  String get typeLabel {
    switch (type) {
      case GameType.twoPlayers:
        return '2 Jugadores';
      case GameType.multiplayer:
        return 'Multijugador';
      case GameType.ai:
        return 'Contra IA';
    }
  }

  // Obtener label del estado
  String get statusLabel {
    switch (status) {
      case GameStatus.waiting:
        return 'En espera';
      case GameStatus.inProgress:
        return 'En progreso';
      case GameStatus.completed:
        return 'Completado';
    }
  }
}
