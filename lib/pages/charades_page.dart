import 'dart:async';

import 'package:flutter/material.dart';

import '../charades/match.dart';
import '../l10n/l10n.dart';
import '../sounds.dart';
import '../theme.dart';
import '../widgets/confirm_leave.dart';
import '../widgets/team_towers.dart';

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
      if (_left <= 0) {
        _timeUp();
      } else if (_left <= tickSeconds) {
        playSound(Sound.tick);
      }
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
    playSound(Sound.timeUp);
    setState(() {
      _words.add(TurnWord(_word, guessed: false));
      _phase = _Phase.review;
    });
  }

  void _answer({required bool guessed}) {
    playSound(guessed ? Sound.correct : Sound.pass);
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
    if (_match.finished) _celebrate();
  }

  void _playAgain() {
    setState(() {
      _match = CharadesMatch(widget.teamCount);
      _phase = _Phase.ready;
    });
  }

  Future<void> _askEnd() async {
    final l10n = context.l10n;
    final end = await confirmLeave(
      context,
      _match.even
          ? l10n.endMatchMessage
          : '${l10n.endMatchMessage}\n\n${l10n.endMatchUneven}',
      title: l10n.endMatchQuestion,
      action: l10n.endMatchAction,
    );
    if (!end || !mounted) return;
    setState(() {
      _match.end();
      _phase = _Phase.result;
    });
    _celebrate();
  }

  void _celebrate() =>
      playSound(_match.winners.length == 1 ? Sound.win : Sound.achievement);

  /// Con minutos: `2:05`. En el último minuto, solo los segundos.
  String get _clock => _left < 60
      ? '$_left'
      : '${_left ~/ 60}:${'${_left % 60}'.padLeft(2, '0')}';

  Future<void> _askExit() async {
    _pause();
    final leave = await confirmLeave(context, context.l10n.leaveMessage);
    if (leave && mounted) Navigator.of(context).pop();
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
      backgroundColor: team.fill,
      appBar: AppBar(
        backgroundColor: team.fill,
        foregroundColor: team.onFill,
        title: Text(
          context.l10n.round(_match.round, CharadesMatch.rounds),
          style: TextStyle(
            fontFamily: displayFont,
            fontSize: 22,
            color: team.onFill,
          ),
        ),
      ),
      body: _Body(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: team.text,
          ),
          onPressed: _startTurn,
          child: Text(context.l10n.startTurn),
        ),
        secondary: OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: team.onFill,
            disabledForegroundColor: team.onFill.withValues(alpha: 0.5),
            side: BorderSide(
              color: team.onFill.withValues(alpha: _match.started ? 1 : 0.4),
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          // Sin turnos jugados no hay nada que resumir.
          onPressed: _match.started ? _askEnd : null,
          child: Text(
            context.l10n.endMatch,
            style: TextStyle(
              fontFamily: Theme.of(context).textTheme.bodyMedium?.fontFamily,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  context.l10n.teamName(team),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 46,
                    height: 1.05,
                    color: team.onFill,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  context.l10n.passPhone,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                    color: team.onFill,
                  ),
                ),
                const SizedBox(height: 36),
                _Scoreboard(match: _match),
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
        title: Text(context.l10n.teamName(_match.team)),
        actions: [
          IconButton(
            tooltip: _paused ? context.l10n.resume : context.l10n.pause,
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
              color: urgent ? AppColors.gold : AppColors.purple,
              backgroundColor: AppColors.surface,
            ),
            const SizedBox(height: 12),
            // Los últimos segundos se avisan con una placa dorada.
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 6),
              decoration: BoxDecoration(
                color: urgent ? AppColors.gold : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                _clock,
                semanticsLabel: context.l10n.seconds(_left),
                style: TextStyle(
                  fontFamily: displayFont,
                  fontSize: 56,
                  height: 1,
                  color: urgent ? AppColors.onGold : AppColors.ink,
                ),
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
                          label: Text(context.l10n.resume),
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
                        child: Text(context.l10n.skip),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 84,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          foregroundColor: AppColors.onGold,
                        ),
                        onPressed: _paused
                            ? null
                            : () => _answer(guessed: true),
                        icon: const Icon(Icons.check),
                        label: Text(context.l10n.guessed),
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
      appBar: AppBar(title: Text(context.l10n.teamName(_match.team))),
      body: _Body(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.onGold,
          ),
          onPressed: _finishTurn,
          child: Text(
            _match.lastTurn ? context.l10n.seeResult : context.l10n.nextTeam,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              context.l10n.points(points),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: displayFont,
                fontSize: 44,
                color: _match.team.text,
              ),
            ),
            Text(
              context.l10n.fixWords,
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
                activeColor: AppColors.purple,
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
      appBar: AppBar(title: Text(context.l10n.result)),
      body: _Body(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.onGold,
          ),
          onPressed: _playAgain,
          child: Text(context.l10n.playAgain),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            children: [
              Text(
                winners.length > 1
                    ? context.l10n.tie
                    : context.l10n.winner(
                        context.l10n.teamName(winners.single),
                      ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: displayFont,
                  fontSize: 40,
                  height: 1.05,
                  color: winners.length > 1
                      ? AppColors.ink
                      : winners.single.text,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(child: TeamTowers(match: _match)),
            ],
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
  final Widget? secondary; // Debajo del botón grande

  const _Body({required this.child, required this.button, this.secondary});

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
              if (secondary != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: secondary,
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

  const _Scoreboard({required this.match});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (i, team) in match.teams.indexed)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(radius: 8, backgroundColor: team.fill),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    context.l10n.teamName(team),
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
