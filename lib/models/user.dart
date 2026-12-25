class User {
  final String id;
  final String name;
  final String email;
  final int totalGames;
  final int gamesWon;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.totalGames,
    required this.gamesWon,
    required this.createdAt,
  });

  // Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'totalGames': totalGames,
      'gamesWon': gamesWon,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Crear desde JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      totalGames: json['totalGames'] as int,
      gamesWon: json['gamesWon'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  // Calcular porcentaje de victorias
  double get winPercentage {
    if (totalGames == 0) return 0;
    return (gamesWon / totalGames) * 100;
  }
}
