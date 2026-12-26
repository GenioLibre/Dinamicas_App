import 'dart:async';

import 'package:flutter/material.dart';

import '../charades/bell.dart';
import '../charades/match.dart';
import '../theme.dart';

enum _Phase { ready, playing, review, result }

class CharadesPage extends StatefulWidget {
  final int teamCount;
  final int seconds;
  final WordDeck deck;

  const CharadesPage({
    super.key,
    required this.teamCount,
    required this.seconds,
    required this.deck,
  });

  @override
  State<CharadesPage> createState() => _CharadesPageState();
}

class _CharadesPageState extends State<CharadesPage>
    with WidgetsBindingObserver {
  late CharadesMatch _match = CharadesMatch(widget.teamCount);
  _Phase _phase = _Phase.ready;
  final List<TurnWord> _words = [];
  String _word = '';
  int _left = 0;
  Timer? _timer;

  bool get _paused => _phase == _Phase.playing && _timer == null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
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

  void _startTurn() {
    setState(() {
      _words.clear();
      _word = widget.deck.next();
      _left = widget.seconds;
      _phase = _Phase.playing;
      _runTimer();
    });
  }

  void _runTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _left--);
      if (_left <= 0) _timeUp();
    });
  }

  void _pause() {
    if (_timer == null) return;
    _timer!.cancel();
    setState(() => _timer = null);
  }

  void _timeUp() {
    _timer?.cancel();
    _timer = null;
    ringBell();
    setState(() {
      _words.add(TurnWord(_word, guessed: false));
      _phase = _Phase.review;
    });
  }

  void _answer({required bool guessed}) {
    setState(() {
      _words.add(TurnWord(_word, guessed: guessed));
      _word = widget.deck.next();
    });
  }

  void _finishTurn() {
    setState(() {
      _match.finishTurn(_words);
      _phase = _match.finished ? _Phase.result : _Phase.ready;
    });
  }

  void _playAgain() {
    setState(() {
      _match = CharadesMatch(widget.teamCount);
      _phase = _Phase.ready;
    });
  }

  Future<void> _askExit() async {
    _pause();
    final exit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Salir?'),
        content: const Text('Se perderán los puntos de esta partida.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
    if (exit == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _phase == _Phase.result,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askExit();
      },
      child: switch (_phase) {
        _Phase.ready => _buildReady(),
        _Phase.playing => _buildPlaying(),
        _Phase.review => _buildReview(),
        _Phase.result => _buildResult(),
      },
    );
  }

  Widget _buildReady() {
    final team = _match.team;
    return Scaffold(
      backgroundColor: team.color,
      appBar: AppBar(
        backgroundColor: team.color,
        foregroundColor: Colors.white,
        title: Text(
          'Ronda ${_match.round} de ${CharadesMatch.rounds}',
          style: const TextStyle(
            fontFamily: displayFont,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
      ),
      body: _Body(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: team.color,
          ),
          onPressed: _startTurn,
          child: const Text('Empezar turno'),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  team.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontSize: 46,
                    height: 1.05,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Pasa el teléfono a quien va a actuar.\nLos demás, sin mirar.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 36),
                _Scoreboard(match: _match, onColor: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaying() {
    final urgent = _left <= 10;
    return Scaffold(
      appBar: AppBar(
        title: Text(_match.team.label),
        actions: [
          IconButton(
            tooltip: _paused ? 'Seguir' : 'Pausar',
            onPressed: _paused ? () => setState(_runTimer) : _pause,
            icon: Icon(_paused ? Icons.play_arrow : Icons.pause),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(
              value: _left / widget.seconds,
              minHeight: 8,
              color: urgent ? AppColors.chip : AppColors.charades,
              backgroundColor: AppColors.surface,
            ),
            const SizedBox(height: 12),
            Text(
              '$_left',
              semanticsLabel: '$_left segundos',
              style: TextStyle(
                fontFamily: displayFont,
                fontSize: 56,
                height: 1,
                color: urgent ? AppColors.chip : AppColors.ink,
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _paused
                      ? FilledButton.icon(
                          onPressed: () => setState(_runTimer),
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Seguir'),
                        )
                      : _WordText(_word),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 84,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.ink,
                        ),
                        onPressed: _paused
                            ? null
                            : () => _answer(guessed: false),
                        child: const Text('Pasar'),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 84,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.charades,
                        ),
                        onPressed: _paused
                            ? null
                            : () => _answer(guessed: true),
                        icon: const Icon(Icons.check),
                        label: const Text('Adivinaron'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReview() {
    final points = _words.where((word) => word.guessed).length;
    return Scaffold(
      appBar: AppBar(title: Text(_match.team.label)),
      body: _Body(
        button: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.charades),
          onPressed: _finishTurn,
          child: Text(_match.lastTurn ? 'Ver resultado' : 'Siguiente equipo'),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              points == 1 ? '1 punto' : '$points puntos',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: displayFont,
                fontSize: 44,
                color: _match.team.color,
              ),
            ),
            const Text(
              '¿Algo mal? Toca la palabra para corregir.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.inkSoft,
              ),
            ),
            const SizedBox(height: 12),
            for (final word in _words)
              CheckboxListTile(
                value: word.guessed,
                activeColor: AppColors.charades,
                title: Text(
                  word.text,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onChanged: (value) => setState(() => word.guessed = value!),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    final winners = _match.winners;
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado')),
      body: _Body(
        button: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.charades),
          onPressed: _playAgain,
          child: const Text('Jugar otra vez'),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  winners.length > 1
                      ? '¡Empate!'
                      : '¡Gana el\n${winners.single.label}!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 42,
                    height: 1.05,
                    color: winners.length > 1
                        ? AppColors.ink
                        : winners.single.color,
                  ),
                ),
                const SizedBox(height: 32),
                _Scoreboard(match: _match),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Contenido con un botón grande fijo abajo.
class _Body extends StatelessWidget {
  final Widget child;
  final Widget button;

  const _Body({required this.child, required this.button});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              Expanded(child: child),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: button,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Palabra tan grande como quepa sin partir ninguna de sus partes.
class _WordText extends StatelessWidget {
  final String text;

  const _WordText(this.text);

  @override
  Widget build(BuildContext context) {
    final longest = text
        .split(' ')
        .fold(0, (n, part) => part.length > n ? part.length : n);
    final width = MediaQuery.sizeOf(context).width - 40;
    return Text(
      text,
      textAlign: TextAlign.center,
      textScaler: TextScaler.noScaling,
      style: TextStyle(
        fontFamily: displayFont,
        fontSize: (width / (longest * 0.66)).clamp(26.0, 60.0),
        height: 1.08,
      ),
    );
  }
}

class _Scoreboard extends StatelessWidget {
  final CharadesMatch match;
  final bool onColor;

  const _Scoreboard({required this.match, this.onColor = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (i, team) in match.teams.indexed)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: onColor ? Colors.white : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(radius: 8, backgroundColor: team.color),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    team.label,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  '${match.scores[i]}',
                  style: const TextStyle(fontFamily: displayFont, fontSize: 24),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
