import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Partida guardada en el teléfono. Si el guardado falla, se juega igual sin él.
abstract final class SavedGame {
  static const _language = 'idioma';
  static const _muted = 'silencio';
  static const _drawn = 'bingo.moderador.cartas';
  static const _board = 'bingo.jugador.tablero';
  static const _marked = 'bingo.jugador.marcadas';
  static const _usedWords = 'charada.palabras';
  static const _usedScramble = 'descifralo.palabras';
  static const _scrambleSkipped = 'descifralo.sin_categorias';
  static const _scrambleCategory = 'descifralo.categoria';
  static const _seenHelp = 'instrucciones.vistas';
  static const _playerNames = 'impostor.jugadores';
  static const _impostorSkipped = 'impostor.sin_categorias';
  static const _impostorHint = 'impostor.pista';
  static const _usedSecrets = 'impostor.palabras';
  static const _favorites = 'menu.favoritos';
  static const _memoryRecord = 'memoria.tiempo';
  static const _usedHidden = 'oculta.cartas';
  static const _scrambleRecord = 'descifralo.record';

  static SharedPreferences? _prefs;

  /// Llamar una vez antes de abrir la app.
  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (error) {
      debugPrint('Sin guardado: $error');
    }
  }

  /// Idioma elegido en el menú; null sigue al teléfono.
  static String? get language => _prefs?.getString(_language);
  static set language(String? code) => code == null
      ? _prefs?.remove(_language)
      : _prefs?.setString(_language, code);

  /// Si ya se mostraron las instrucciones de [game].
  static bool sawHelp(String game) =>
      _prefs == null ||
      (_prefs!.getStringList(_seenHelp)?.contains(game) ?? false);

  static void rememberHelp(String game) => _prefs?.setStringList(_seenHelp, [
    ...?_prefs!.getStringList(_seenHelp),
    game,
  ]);

  /// Si los sonidos están apagados.
  static bool get muted => _prefs?.getBool(_muted) ?? false;
  static set muted(bool value) => _prefs?.setBool(_muted, value);

  /// Números de las cartas que ya salieron, la más reciente primero.
  static List<int> get drawn => _read(_drawn);
  static set drawn(List<int> numbers) => _write(_drawn, numbers);

  /// Números de las cartas del tablero, en orden.
  static List<int> get board => _read(_board);
  static set board(List<int> numbers) => _write(_board, numbers);

  /// Casillas marcadas del tablero.
  static List<int> get marked => _read(_marked);
  static set marked(List<int> cells) => _write(_marked, cells);

  /// Palabras de Charada que ya salieron.
  static Set<String> get usedWords => {...?_prefs?.getStringList(_usedWords)};
  static set usedWords(Set<String> words) =>
      _prefs?.setStringList(_usedWords, words.toList());

  /// Palabras de Descífralo que ya salieron, la más antigua primero.
  static Set<String> get usedScramble => {
    ...?_prefs?.getStringList(_usedScramble),
  };
  static set usedScramble(Set<String> words) =>
      _prefs?.setStringList(_usedScramble, words.toList());

  /// Categorías que se quitaron en Descífralo; así, una nueva sale marcada.
  static Set<String> get skippedCategories => {
    ...?_prefs?.getStringList(_scrambleSkipped),
  };
  static set skippedCategories(Set<String> names) =>
      _prefs?.setStringList(_scrambleSkipped, names.toList());

  /// Si Descífralo muestra la categoría de cada palabra.
  static bool get scrambleCategory =>
      _prefs?.getBool(_scrambleCategory) ?? false;
  static set scrambleCategory(bool show) =>
      _prefs?.setBool(_scrambleCategory, show);

  /// Torre más alta de Descífralo, por nivel y segundos por palabra.
  /// Los récords de antes de elegir el tiempo cuentan como los de 30.
  static int scrambleRecord(String level, int seconds) =>
      _prefs?.getInt('$_scrambleRecord.$level.$seconds') ??
      (seconds == 30 ? _prefs?.getInt('$_scrambleRecord.$level') : null) ??
      0;
  static void setScrambleRecord(String level, int seconds, int floors) =>
      _prefs?.setInt('$_scrambleRecord.$level.$seconds', floors);

  /// Nombres de la última partida de El Impostor; vacío si no lo pusieron.
  static List<String> get playerNames =>
      _prefs?.getStringList(_playerNames) ?? const [];
  static set playerNames(List<String> names) =>
      _prefs?.setStringList(_playerNames, names);

  /// Categorías que se quitaron en El Impostor.
  static Set<String> get impostorSkipped => {
    ...?_prefs?.getStringList(_impostorSkipped),
  };
  static set impostorSkipped(Set<String> names) =>
      _prefs?.setStringList(_impostorSkipped, names.toList());

  /// Si el impostor ve la categoría de la palabra.
  static bool get impostorHint => _prefs?.getBool(_impostorHint) ?? true;
  static set impostorHint(bool show) => _prefs?.setBool(_impostorHint, show);

  /// Palabras secretas que ya salieron, en español.
  static Set<String> get usedSecrets => {
    ...?_prefs?.getStringList(_usedSecrets),
  };
  static set usedSecrets(Set<String> words) =>
      _prefs?.setStringList(_usedSecrets, words.toList());

  /// Juegos favoritos, en el orden en que se agregaron.
  static List<String> get favorites =>
      _prefs?.getStringList(_favorites) ?? const [];
  static set favorites(List<String> games) =>
      _prefs?.setStringList(_favorites, games);

  /// Mejor tiempo en Memoria a solas, en décimas, por número de parejas.
  static int? memoryRecord(int pairs) =>
      _prefs?.getInt('$_memoryRecord.$pairs');
  static void setMemoryRecord(int pairs, int tenths) =>
      _prefs?.setInt('$_memoryRecord.$pairs', tenths);

  /// Números de las cartas que ya salieron en Carta Oculta.
  static List<int> get usedHidden => _read(_usedHidden);
  static set usedHidden(List<int> numbers) => _write(_usedHidden, numbers);

  static List<int> _read(String key) => [
    for (final value in _prefs?.getStringList(key) ?? const <String>[])
      ?int.tryParse(value),
  ];

  static void _write(String key, List<int> values) {
    _prefs?.setStringList(key, [for (final value in values) '$value']);
  }
}
