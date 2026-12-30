import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../sounds.dart';
import '../theme.dart';
import '../unscramble/puzzle.dart';
import '../widgets/confirm_leave.dart';
import '../widgets/tower.dart';

enum _Phase { playing, answer, result }

class UnscramblePage extends StatefulWidget {
  /// Cuántas palabras se pueden pasar.
  static const lives = 3;
  static const helps = 3;

  final ScrambleLevel level;
  final int seconds; // Por palabra
  final bool showCategory;
  final ScrambleDeck deck;

  const UnscramblePage({
    super.key,
    required this.level,
    required this.seconds,
    this.showCategory = false,
    required this.deck,
  });

  @override
  State<UnscramblePage> createState() => _UnscramblePageState();
}

class _UnscramblePageState extends State<UnscramblePage>
    with WidgetsBindingObserver {
  late ScramblePuzzle _puzzle;
  _Phase _phase = _Phase.playing;

  /// Pisos de la torre: uno por palabra acertada.
  int _floors = 0;
  int _lives = UnscramblePage.lives;
  int _helps = UnscramblePage.helps;
  bool _hintShown = false;
  bool _newRecord = false;
  int _left = 0;
  Timer? _timer;

  bool get _timedOut => _left <= 0;

  int get _record =>
      SavedGame.scrambleRecord(widget.level.name, widget.seconds);

  bool get _paused => _phase == _Phase.playing && _timer == null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _nextWord();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _pause();
  }

  void _nextWord() {
    _puzzle = ScramblePuzzle(widget.deck.next());
    _hintShown = false;
    _left = widget.seconds;
    _phase = _Phase.playing;
    _runTimer();
  }

  void _runTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _left--);
      if (_timedOut) {
        playSound(Sound.timeUp);
        _showAnswer();
      } else if (_left <= tickSeconds) {
        playSound(Sound.tick);
      }
    });
  }

  void _pause() {
    if (_timer == null) return;
    setState(_stopTimer);
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _showAnswer() {
    setState(() {
      _stopTimer();
      _phase = _Phase.answer;
    });
  }

  void _pass() {
    playSound(Sound.pass);
    _lives--;
    _showAnswer();
  }

  /// Cambia las fichas y revisa si la palabra ya está.
  void _play(VoidCallback move) {
    setState(move);
    if (!_puzzle.full) return;
    if (!_puzzle.solved) {
      HapticFeedback.heavyImpact();
      playSound(Sound.wrong);
      return;
    }
    HapticFeedback.mediumImpact();
    playSound(Sound.correct);
    _floors++;
    if (_floors > _record) {
      SavedGame.setScrambleRecord(widget.level.name, widget.seconds, _floors);
      _newRecord = true;
    }
    _showAnswer();
  }

  void _useHelp(VoidCallback help) {
    _helps--;
    _play(help);
  }

  void _continue() {
    setState(() {
      _timedOut ? _phase = _Phase.result : _nextWord();
    });
    if (_phase == _Phase.result && _floors > 0) {
      playSound(_newRecord ? Sound.win : Sound.achievement);
    }
  }

  void _playAgain() {
    setState(() {
      _floors = 0;
      _lives = UnscramblePage.lives;
      _helps = UnscramblePage.helps;
      _newRecord = false;
      _nextWord();
    });
  }

  Future<void> _askExit() async {
    _pause();
    final leave = await confirmLeave(context, context.l10n.leaveTower);
    if (leave && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: _phase == _Phase.result,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askExit();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.scrambleLevelName(widget.level)),
          actions: [
            if (_phase == _Phase.playing)
              IconButton(
                tooltip: _paused ? l10n.resume : l10n.pause,
                onPressed: _paused ? () => setState(_runTimer) : _pause,
                icon: Icon(_paused ? Icons.play_arrow : Icons.pause),
              ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: switch (_phase) {
                _Phase.playing => _buildPlaying(),
                _Phase.answer => _buildAnswer(),
                _Phase.result => _buildResult(),
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaying() {
    final l10n = context.l10n;
    return Column(
      children: [
        _buildStatus(),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: _paused
                  ? FilledButton.icon(
                      onPressed: () => setState(_runTimer),
                      icon: const Icon(Icons.play_arrow),
                      label: Text(l10n.resume),
                    )
                  : _buildLetters(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
          child: Row(
            spacing: 8,
            children: [
              _tool(Icons.shuffle, l10n.shuffle, () {
                setState(_puzzle.shuffle);
              }),
              _tool(
                Icons.lightbulb_outline,
                l10n.hint,
                _helps > 0 && !_hintShown
                    ? () => _useHelp(() => _hintShown = true)
                    : null,
              ),
              _tool(
                Icons.spellcheck,
                l10n.letter,
                _helps > 0 ? () => _useHelp(_puzzle.revealLetter) : null,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.onGold,
              ),
              onPressed: _paused || _lives == 0 ? null : _pass,
              icon: const Icon(Icons.skip_next),
              label: Text('${l10n.giveUp} ($_lives)'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatus() {
    final l10n = context.l10n;
    final urgent = _left <= 5;
    return Column(
      children: [
        LinearProgressIndicator(
          value: _left / widget.seconds,
          minHeight: 8,
          color: urgent ? AppColors.gold : AppColors.purple,
          backgroundColor: AppColors.surface,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  label: l10n.livesLeft(_lives),
                  child: Row(
                    children: [
                      for (var i = 0; i < UnscramblePage.lives; i++)
                        Icon(
                          i < _lives ? Icons.favorite : Icons.favorite_border,
                          color: AppColors.purple,
                          size: 24,
                        ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: urgent ? AppColors.gold : null,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '$_left',
                  semanticsLabel: l10n.seconds(_left),
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 42,
                    height: 1,
                    color: urgent ? AppColors.onGold : AppColors.ink,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  l10n.floors(_floors),
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLetters() {
    final l10n = context.l10n;
    final wrong = _puzzle.full && !_puzzle.solved;
    return LayoutBuilder(
      builder: (context, box) {
        const gap = 6.0;
        final count = _puzzle.answer.length;
        // Hasta 8 por fila: así ninguna palabra pasa de dos filas.
        final perRow = (count / (count / 8).ceil()).ceil();
        final size = min(58.0, (box.maxWidth - gap * (perRow - 1)) / perRow);
        Widget rows(Widget Function(int) cell) => SizedBox(
          width: size * perRow + gap * (perRow - 1) + 1,
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: gap,
            runSpacing: gap,
            children: [for (var i = 0; i < count; i++) cell(i)],
          ),
        );
        return Column(
          children: [
            if (widget.showCategory)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lilac,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    l10n.categoryIs(
                      _puzzle.word.categories
                          .map(l10n.scrambleCategory)
                          .join(', '),
                    ),
                    textScaler: MediaQuery.textScalerOf(
                      context,
                    ).clamp(maxScaleFactor: 1.1),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onGold,
                    ),
                  ),
                ),
              ),
            SizedBox(
              height: 48,
              child: Center(
                child: Text(
                  wrong
                      ? l10n.almost
                      : _hintShown
                      ? _puzzle.word.hint
                      : l10n.tapLetters,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  textScaler: MediaQuery.textScalerOf(
                    context,
                  ).clamp(maxScaleFactor: 1.1),
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.2,
                    fontWeight: _hintShown || wrong
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: _hintShown || wrong
                        ? AppColors.purple
                        : AppColors.inkSoft,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            rows((slot) {
              final tile = _puzzle.slots[slot];
              return _Tile(
                key: ValueKey('slot$slot'),
                letter: tile == null ? null : _puzzle.tiles[tile],
                size: size,
                color: _puzzle.locked.contains(slot)
                    ? AppColors.gold
                    : wrong
                    ? AppColors.lilac
                    : Colors.white,
                outlined: true,
                onTap: tile == null || _puzzle.locked.contains(slot)
                    ? null
                    : () => _play(() => _puzzle.takeBack(slot)),
              );
            }),
            const SizedBox(height: 28),
            rows(
              (tile) => _Tile(
                key: ValueKey('tile$tile'),
                letter: _puzzle.isPlaced(tile) ? null : _puzzle.tiles[tile],
                size: size,
                color: _puzzle.isPlaced(tile)
                    ? AppColors.surface
                    : AppColors.purple,
                onTap: _puzzle.isPlaced(tile)
                    ? null
                    : () => _play(() => _puzzle.place(tile)),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _tool(IconData icon, String label, VoidCallback? onPressed) {
    final paid = icon != Icons.shuffle;
    return Expanded(
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.ink,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        ),
        onPressed: _paused ? null : onPressed,
        child: Column(
          children: [
            Icon(icon, size: 24),
            FittedBox(
              child: Text(
                paid ? '$label ($_helps)' : label,
                style: const TextStyle(fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswer() {
    final l10n = context.l10n;
    final word = _puzzle.word;
    final solved = _puzzle.solved;
    final floors = l10n.floors(_floors);
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(
                    solved
                        ? l10n.wellDone
                        : _timedOut
                        ? '${l10n.timeUp} ${l10n.theWordWas}'
                        : l10n.theWordWas,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.inkSoft,
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    child: Text(
                      word.text,
                      style: const TextStyle(
                        fontFamily: displayFont,
                        fontSize: 52,
                        height: 1.1,
                        color: AppColors.purple,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    word.hint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      height: 1.3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (solved) Tower(floors: _floors, visible: 4, dropLast: true),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            solved || _timedOut ? floors : '$floors, ${l10n.livesLeft(_lives)}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),
        _bigButton(_timedOut ? l10n.seeTower : l10n.nextWord, _continue),
      ],
    );
  }

  Widget _buildResult() {
    final l10n = context.l10n;
    return Column(
      children: [
        const SizedBox(height: 12),
        Text(
          _newRecord ? l10n.newRecord : l10n.yourTower,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: displayFont,
            fontSize: 38,
            height: 1.1,
            color: AppColors.purple,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${l10n.floors(_floors)}. ${l10n.record(_record)}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: AppColors.inkSoft,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: _floors == 0
                  ? Text(
                      l10n.emptyTower,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18),
                    )
                  // Se aleja lo necesario para verla completa.
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Tower(floors: _floors),
                    ),
            ),
          ),
        ),
        _bigButton(l10n.playAgain, _playAgain),
      ],
    );
  }

  Widget _bigButton(String label, VoidCallback onPressed) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
    child: SizedBox(
      width: double.infinity,
      height: 60,
      child: FilledButton(onPressed: onPressed, child: Text(label)),
    ),
  );
}

/// Ficha o casilla. Sin letra es un hueco.
class _Tile extends StatelessWidget {
  final String? letter;
  final double size;
  final Color color;
  final bool outlined;
  final VoidCallback? onTap;

  const _Tile({
    super.key,
    required this.letter,
    required this.size,
    required this.color,
    this.outlined = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: max(size, 46),
      child: Material(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: outlined
              ? const BorderSide(color: AppColors.purple, width: 2)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: letter == null
                ? null
                : Text(
                    letter!,
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(
                      fontFamily: displayFont,
                      fontSize: size * 0.56,
                      height: 1,
                      color: color == AppColors.purple
                          ? Colors.white
                          : AppColors.ink,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
