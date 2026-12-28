import 'dart:math';

import '../models/saved_game.dart';
import 'words.dart';

/// Nivel por cantidad de letras.
enum ScrambleLevel {
  easy(3, 5),
  medium(6, 7),
  hard(8, 10),
  expert(11, 99);

  const ScrambleLevel(this.minLetters, this.maxLetters);

  final int minLetters;
  final int maxLetters;
}

/// Tema de una palabra; puede tener varios.
enum ScrambleCategory {
  name,
  place,
  people,
  book,
  thing,
  food,
  animal,
  nature,
  feeling,
  verb,
  event,
  belief,
  parable,
}

/// Palabra en un idioma, con su pista y sus categorías.
class ScrambleWord {
  final String text;
  final String hint;
  final Set<ScrambleCategory> categories;

  const ScrambleWord(this.text, this.hint, this.categories);

  /// Letras en mayúscula y sin tildes: `MOISES`.
  List<String> get letters => [
    for (final letter in text.toUpperCase().split('')) _plain[letter] ?? letter,
  ];

  static const _plain = {
    'Á': 'A', 'À': 'A', 'Â': 'A', 'Ã': 'A', 'É': 'E', 'Ê': 'E', 'Í': 'I', //
    'Ó': 'O', 'Ô': 'O', 'Õ': 'O', 'Ú': 'U', 'Ü': 'U', 'Ç': 'C',
  };
}

/// Palabras de un nivel que tengan alguna de las categorías pedidas.
List<ScrambleWord> scrambleWords(
  String language,
  ScrambleLevel level, {
  Iterable<ScrambleCategory> categories = ScrambleCategory.values,
}) {
  final words = <ScrambleWord>[];
  for (final (own, texts) in scrambleEntries) {
    final (text, hint) = texts[language]!;
    if (text.length >= level.minLetters &&
        text.length <= level.maxLetters &&
        categories.any(own.contains)) {
      words.add(ScrambleWord(text, hint, own));
    }
  }
  return words;
}

/// Da primero las palabras nuevas y luego las que salieron hace más tiempo.
class ScrambleDeck {
  final List<ScrambleWord> _all;
  final Random _random;
  final List<ScrambleWord> _left = [];

  ScrambleDeck(this._all, {Random? random}) : _random = random ?? Random();

  ScrambleWord next() {
    if (_left.isEmpty) {
      final used = SavedGame.usedScramble;
      final byText = {for (final word in _all) word.text: word};
      _left
        ..addAll(
          _all.where((w) => !used.contains(w.text)).toList()..shuffle(_random),
        )
        ..addAll([for (final text in used) ?byText[text]]);
    }
    final word = _left.removeAt(0);
    SavedGame.usedScramble = SavedGame.usedScramble
      ..remove(word.text)
      ..add(word.text);
    return word;
  }
}

/// Fichas revueltas y casillas de una palabra.
class ScramblePuzzle {
  final ScrambleWord word;
  final Random _random;

  /// Letra correcta de cada casilla.
  final List<String> answer;

  /// Fichas abajo, en el orden que se ven.
  final List<String> tiles;

  /// Ficha puesta en cada casilla; null si está vacía.
  final List<int?> slots;

  /// Casillas puestas por la ayuda; no se pueden quitar.
  final Set<int> locked = {};

  ScramblePuzzle(this.word, {Random? random})
    : _random = random ?? Random(),
      answer = word.letters,
      tiles = word.letters,
      slots = List.filled(word.letters.length, null) {
    // Nunca sale ya ordenada.
    do {
      tiles.shuffle(_random);
    } while (tiles.join() == answer.join());
  }

  bool isPlaced(int tile) => slots.contains(tile);
  bool get full => !slots.contains(null);
  bool get solved =>
      [for (final tile in slots) tile == null ? '' : tiles[tile]].join() ==
      answer.join();

  void place(int tile) {
    final slot = slots.indexOf(null);
    if (slot >= 0 && !isPlaced(tile)) slots[slot] = tile;
  }

  void takeBack(int slot) {
    if (!locked.contains(slot)) slots[slot] = null;
  }

  /// Revuelve las fichas que siguen abajo, sin mover las ya puestas.
  void shuffle() {
    final loose = [
      for (var i = 0; i < tiles.length; i++)
        if (!isPlaced(i)) i,
    ];
    final letters = [for (final i in loose) tiles[i]]..shuffle(_random);
    for (final (n, i) in loose.indexed) {
      tiles[i] = letters[n];
    }
  }

  /// Pone la primera letra que falta o está mal.
  void revealLetter() {
    bool right(int slot) =>
        slots[slot] != null && tiles[slots[slot]!] == answer[slot];
    final slot = [
      for (var i = 0; i < slots.length; i++)
        if (!right(i)) i,
    ].firstOrNull;
    if (slot == null) return;
    final rightTiles = {
      for (var i = 0; i < slots.length; i++)
        if (right(i)) slots[i],
    };
    final tile = [
      for (var i = 0; i < tiles.length; i++)
        if (tiles[i] == answer[slot] && !rightTiles.contains(i)) i,
    ].first;
    final from = slots.indexOf(tile);
    if (from >= 0) slots[from] = null;
    slots[slot] = tile;
    locked.add(slot);
  }
}
