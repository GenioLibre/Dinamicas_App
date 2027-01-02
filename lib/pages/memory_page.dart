import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../memory/match.dart';
import '../models/saved_game.dart';
import '../sounds.dart';
import '../theme.dart';
import '../widgets/confirm_leave.dart';
import '../widgets/game_body.dart';
import '../widgets/memory_card.dart';

enum _Phase { ready, playing, result }

class MemoryPage extends StatefulWidget {
  /// Cuánto se ven dos cartas distintas.
  static const look = Duration(milliseconds: 800);

  /// Cuánto se ve el cuadro completo.
  static const admire = Duration(milliseconds: 1500);

  final int teamCount;
  final MemorySize size;

  const MemoryPage({super.key, required this.teamCount, required this.size});

  @override
  State<MemoryPage> createState() => _MemoryPageState();
}

class _MemoryPageState extends State<MemoryPage> with WidgetsBindingObserver {
  late MemoryMatch _match = MemoryMatch(widget.teamCount);
  late MemoryBoard _board = MemoryBoard(widget.size);
  _Phase _phase = _Phase.ready;
  bool _newRecord = false;

  /// Décimas de este turno antes de la última pausa.
  int _before = 0;
  Timer? _clock;
  Timer? _wait;

  int get _time => _before + (_clock?.tick ?? 0);
  bool get _paused =>
      _phase == _Phase.playing && _clock == null && !_board.finished;
  Color get _fill => _match.solo ? AppColors.purple : _match.team.fill;
  Color get _onFill => _match.solo ? Colors.white : _match.team.onFill;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preload();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _clock?.cancel();
    _wait?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _pause();
  }

  /// Carga las pinturas antes de voltearlas.
  void _preload() {
    for (final card in _board.cards.toSet()) {
      precacheImage(MemoryCard.imageOf(card), context, onError: (_, _) {});
    }
  }

  void _start() => setState(() {
    _phase = _Phase.playing;
    _runClock();
  });

  void _runClock() {
    _clock = Timer.periodic(
      const Duration(milliseconds: 100),
      (_) => setState(() {}),
    );
  }

  void _stopClock() {
    _before = _time;
    _clock?.cancel();
    _clock = null;
  }

  void _pause() {
    if (_clock != null) setState(_stopClock);
  }

  void _flip(int index) {
    if (_paused) return;
    final flip = _board.flip(index);
    if (flip == MemoryFlip.ignored) return;
    setState(() {
      if (_board.finished) _stopClock();
    });
    if (flip == MemoryFlip.pair) playSound(Sound.correct);
    if (flip == MemoryFlip.miss) {
      _wait = Timer(MemoryPage.look, () => setState(_board.up.clear));
    }
    if (_board.finished) _wait = Timer(MemoryPage.admire, _finishTurn);
  }

  void _finishTurn() {
    final pairs = widget.size.pairs;
    setState(() {
      _match.times.add(_before);
      _before = 0;
      if (_match.finished) {
        _phase = _Phase.result;
        // El récord es de quien juega a solas.
        final record = SavedGame.memoryRecord(pairs);
        final time = _match.times.first;
        _newRecord = _match.solo && (record == null || time < record);
        if (_newRecord) SavedGame.setMemoryRecord(pairs, time);
      } else {
        // Cartas nuevas: quien miraba no lleva ventaja.
        _board = MemoryBoard(widget.size);
        _phase = _Phase.ready;
      }
    });
    if (_match.finished) {
      playSound(_match.winners.length == 1 ? Sound.win : Sound.achievement);
    } else {
      _preload();
    }
  }

  void _playAgain() {
    setState(() {
      _match = MemoryMatch(widget.teamCount);
      _board = MemoryBoard(widget.size);
      _phase = _Phase.ready;
    });
    _preload();
  }

  Future<void> _askExit() async {
    _pause();
    final leave = await confirmLeave(context, context.l10n.leaveImpostor);
    if (leave && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop:
          _phase == _Phase.result ||
          _phase == _Phase.ready && _match.times.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askExit();
      },
      child: switch (_phase) {
        _Phase.ready => _buildReady(),
        _Phase.playing => _buildTable(),
        _Phase.result => _buildResult(),
      },
    );
  }

  Widget _buildReady() {
    final l10n = context.l10n;
    final text = TextStyle(
      fontSize: 19,
      height: 1.35,
      fontWeight: FontWeight.w500,
      color: _onFill,
    );
    final record = SavedGame.memoryRecord(widget.size.pairs);
    return Scaffold(
      backgroundColor: _fill,
      appBar: AppBar(backgroundColor: _fill, foregroundColor: _onFill),
      body: GameBody(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: _match.solo ? AppColors.purple : _match.team.text,
          ),
          onPressed: _start,
          child: Text(_match.solo ? l10n.start : l10n.startTurn),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  _match.solo ? l10n.memoryTitle : l10n.teamName(_match.team),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 46,
                    height: 1.05,
                    color: _onFill,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.memoryReady(widget.size.pairs),
                  textAlign: TextAlign.center,
                  style: text,
                ),
                const SizedBox(height: 32),
                if (_match.solo && record != null)
                  Text(
                    l10n.memoryBest(MemoryMatch.format(record)),
                    style: text.copyWith(fontWeight: FontWeight.w700),
                  ),
                _Times(_match),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTable() {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _match.solo ? l10n.memoryTitle : l10n.teamName(_match.team),
        ),
        actions: [
          if (_clock != null)
            IconButton(
              tooltip: l10n.pause,
              onPressed: _pause,
              icon: const Icon(Icons.pause),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Column(
                spacing: 10,
                children: [
                  Container(
                    height: 52,
                    width: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _fill,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      _board.finished
                          ? MemoryMatch.format(_time)
                          : MemoryMatch.clock(_time),
                      style: TextStyle(
                        fontFamily: displayFont,
                        fontSize: 32,
                        height: 1.1,
                        color: _onFill,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _grid(),
                        if (_paused)
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.gold,
                              foregroundColor: AppColors.onGold,
                            ),
                            onPressed: () => setState(_runClock),
                            icon: const Icon(Icons.play_arrow),
                            label: Text(l10n.resume),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _grid() {
    const gap = 6.0;
    final MemorySize(:columns, :rows) = widget.size;
    return LayoutBuilder(
      builder: (context, box) {
        // Las cartas más grandes que quepan, siempre de 2 x 3.
        final width = min(
          (box.maxWidth - gap * (columns - 1)) / columns,
          (box.maxHeight - gap * (rows - 1)) / rows * 2 / 3,
        );
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: gap,
            children: [
              for (var y = 0; y < rows; y++)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: gap,
                  children: [
                    for (var x = 0; x < columns; x++)
                      SizedBox(
                        width: width,
                        height: width * 1.5,
                        child: _card(y * columns + x),
                      ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _card(int index) {
    final l10n = context.l10n;
    final card = _board.cards[index];
    final found = _board.found.contains(index);
    // En pausa se tapan todas: nadie estudia el cuadro gratis.
    final shown = !_paused && (found || _board.up.contains(index));
    return Semantics(
      button: !shown,
      label: shown
          ? l10n.cardName(card)
          : l10n.cardCount(index + 1, _board.cards.length),
      child: GestureDetector(
        // Cuenta al bajar el dedo: aquí importa la rapidez.
        onTapDown: (_) => _flip(index),
        onTap: () {},
        child: MemoryCard(
          card: card,
          shown: shown,
          frame: found ? (_match.solo ? AppColors.gold : _fill) : null,
        ),
      ),
    );
  }

  Widget _buildResult() {
    final l10n = context.l10n;
    final winners = _match.winners;
    final tie = winners.length > 1;
    final pairs = widget.size.pairs;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.result)),
      body: GameBody(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.onGold,
          ),
          onPressed: _playAgain,
          child: Text(l10n.playAgain),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Icon(Icons.emoji_events, size: 72, color: AppColors.gold),
                const SizedBox(height: 8),
                Text(
                  _match.solo
                      ? MemoryMatch.format(_match.times.first)
                      : tie
                      ? l10n.tie
                      : l10n.winner(l10n.teamName(winners.single)),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: _match.solo ? 64 : 40,
                    height: 1.05,
                    color: _match.solo
                        ? AppColors.purple
                        : tie
                        ? AppColors.ink
                        : winners.single.text,
                  ),
                ),
                const SizedBox(height: 24),
                if (_match.solo)
                  Text(
                    _newRecord
                        ? l10n.newRecord
                        : l10n.memoryBest(
                            MemoryMatch.format(
                              SavedGame.memoryRecord(pairs) ??
                                  _match.times.first,
                            ),
                          ),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                else
                  _Times(_match),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Tiempos de los equipos que ya jugaron, el más rápido arriba.
class _Times extends StatelessWidget {
  final MemoryMatch match;

  const _Times(this.match);

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final (team, time) in match.ranking)
        Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              CircleAvatar(radius: 9, backgroundColor: team.fill),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.teamName(team),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                MemoryMatch.format(time),
                style: const TextStyle(
                  fontFamily: displayFont,
                  fontSize: 26,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
    ],
  );
}
