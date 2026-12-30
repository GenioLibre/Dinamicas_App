import 'dart:math';

import '../models/saved_game.dart';
import '../unscramble/puzzle.dart';
import '../unscramble/words.dart';
import 'known_words.dart';

/// Palabra secreta. Al impostor se le puede mostrar solo la categoría.
typedef SecretWord = ({String key, String text, ScrambleCategory category});

/// Palabras conocidas de Descífralo que tengan alguna de las categorías.
List<SecretWord> secretWords(
  String language,
  Iterable<ScrambleCategory> categories,
) => [
  for (final (own, texts) in scrambleEntries)
    if (knownWords.contains(texts['es']!.$1) && categories.any(own.contains))
      (key: texts['es']!.$1, text: texts[language]!.$1, category: own.first),
];

/// Elige una que no haya salido; al agotarse, empiezan de nuevo.
SecretWord pickSecret(List<SecretWord> words, {Random? random}) {
  var fresh = [
    for (final word in words)
      if (!SavedGame.usedSecrets.contains(word.key)) word,
  ];
  if (fresh.isEmpty) {
    SavedGame.usedSecrets = SavedGame.usedSecrets.difference({
      for (final word in words) word.key,
    });
    fresh = words;
  }
  final word = fresh[(random ?? Random()).nextInt(fresh.length)];
  SavedGame.usedSecrets = SavedGame.usedSecrets..add(word.key);
  return word;
}

/// Reglas de una partida. Los jugadores se nombran por su posición.
class ImpostorGame {
  static const minPlayers = 3;
  static const maxPlayers = 12;

  /// Con menos jugadores, dos impostores ganarían casi siempre.
  static const minForTwo = 6;

  final int players;
  late final Set<int> impostors;
  final Set<int> _out = {};
  final Random _random;

  /// Quién da la primera pista de la ronda.
  late int starter;
  int round = 1;

  /// El último impostor adivinó la palabra al ser descubierto.
  bool guessed = false;

  ImpostorGame({required this.players, int impostorCount = 1, Random? random})
    : _random = random ?? Random() {
    final shuffled = List.generate(players, (i) => i)..shuffle(_random);
    impostors = {...shuffled.take(impostorCount)};
    _chooseStarter();
  }

  List<int> get alive => [
    for (var i = 0; i < players; i++)
      if (!_out.contains(i)) i,
  ];

  /// Los que siguen, desde quien empieza la ronda.
  List<int> get order => [
    ...alive.where((player) => player >= starter),
    ...alive.where((player) => player < starter),
  ];

  int get _impostorsLeft => alive.where(impostors.contains).length;

  bool get allCaught => _impostorsLeft == 0;

  /// Con tantos impostores como inocentes, ya nadie puede sacarlos.
  bool get survived => _impostorsLeft > 0 && _impostorsLeft * 2 >= alive.length;

  bool get impostorsWin => survived || (allCaught && guessed);

  void eliminate(int player) => _out.add(player);

  void nextRound() {
    round++;
    _chooseStarter();
  }

  void _chooseStarter() => starter = alive[_random.nextInt(alive.length)];
}
