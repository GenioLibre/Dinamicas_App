import 'dart:async';

import 'package:flutter/material.dart';

import '../charades/match.dart';
import '../hidden_card/match.dart';
import '../l10n/l10n.dart';
import '../models/card.dart';
import '../sounds.dart';
import '../theme.dart';
import '../widgets/confirm_leave.dart';
import '../widgets/game_body.dart';
import '../widgets/hidden_picture.dart';
import '../widgets/team_towers.dart';

enum _Phase {
  /// Los cuadros se abren y cualquier equipo puede tocar su botón.
  playing,

  /// Un equipo responde.
  answering,

  /// Ya se ve la carta y el grupo dice si acertaron.
  judging,

  /// Ya se ve la carta y los puntos están dados.
  revealed,
  result,
}

class HiddenPage extends StatefulWidget {
  static const answerSeconds = 10;

  /// Tras un botón, los toques que llegan tarde no eligen nada.
  static const lateTap = Duration(milliseconds: 600);

  final int teamCount;
  final HiddenLevel level;

  const HiddenPage({super.key, required this.teamCount, required this.level});

  @override
  State<HiddenPage> createState() => _HiddenPageState();
}

class _HiddenPageState extends State<HiddenPage> with WidgetsBindingObserver {
  late HiddenMatch _match = HiddenMatch(widget.teamCount, widget.level);
  _Phase _phase = _Phase.playing;
  int _card = 0;
  int _opened = 0;
  int _left = 0;
  CharadesTeam? _team;
  bool? _right;
  final Set<CharadesTeam> _out = {};
  final Set<BingoCard> _wrong = {};
  Timer? _timer;
  Timer? _lock;

  HiddenRound get _round => _match.rounds[_card];
  bool get _allOpen => _opened >= HiddenRound.tiles;
  bool get _shown => _phase == _Phase.judging || _phase == _Phase.revealed;
  bool get _paused => _phase == _Phase.playing && !_allOpen && _timer == null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _lock?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _pause();
  }

  void _pause() {
    if (_phase != _Phase.playing) return;
    setState(_stopTimer);
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  /// Abre cuadros hasta que se ve toda la imagen.
  void _openTiles() {
    if (_opened == 0) _opened = 1;
    if (_allOpen) return;
    _timer = Timer.periodic(Duration(seconds: widget.level.seconds), (_) {
      setState(() {
        _opened++;
        if (_allOpen) _stopTimer();
      });
    });
  }

  void _buzz(CharadesTeam team) {
    if (_phase != _Phase.playing || _paused || _out.contains(team)) return;
    playSound(Sound.tick);
    setState(() {
      _stopTimer();
      _team = team;
      _phase = _Phase.answering;
      _left = HiddenPage.answerSeconds;
      _lock = Timer(HiddenPage.lateTap, () => setState(() => _lock = null));
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _left--);
        if (_left <= 0) {
          _timeUp();
        } else if (_left <= tickSeconds) {
          playSound(Sound.tick);
        }
      });
    });
  }

  void _timeUp() {
    playSound(Sound.timeUp);
    widget.level.hasOptions ? _miss() : _showCard();
  }

  /// Elige un nombre de la lista.
  void _choose(BingoCard card) {
    if (card != _round.card) {
      playSound(Sound.wrong);
      _wrong.add(card);
      _miss();
      return;
    }
    _showCard();
    _judge(right: true);
  }

  /// El equipo queda fuera de esta carta y los demás siguen.
  void _miss() {
    setState(() {
      _stopTimer();
      _out.add(_team!);
      _team = null;
      if (_out.length == _match.teams.length) {
        _phase = _Phase.revealed;
      } else {
        _phase = _Phase.playing;
        _openTiles();
      }
    });
  }

  void _showCard() {
    setState(() {
      _stopTimer();
      _phase = _Phase.judging;
    });
  }

  void _judge({required bool right}) {
    playSound(right ? Sound.correct : Sound.wrong);
    setState(() {
      _match.judge(
        _team!,
        right: right,
        points: HiddenRound.pointsFor(_opened),
      );
      _right = right;
      _phase = _Phase.revealed;
    });
  }

  void _nobody() {
    playSound(Sound.pass);
    setState(() {
      _stopTimer();
      _team = null;
      _phase = _Phase.revealed;
    });
  }

  void _nextCard() {
    final last = _card == _match.rounds.length - 1;
    setState(() {
      if (last) {
        _phase = _Phase.result;
        return;
      }
      _card++;
      _reset();
      _openTiles();
    });
    if (last) {
      playSound(_match.winners.length == 1 ? Sound.win : Sound.achievement);
    }
  }

  void _reset() {
    _opened = 0;
    _team = null;
    _right = null;
    _out.clear();
    _wrong.clear();
    _phase = _Phase.playing;
  }

  void _playAgain() {
    setState(() {
      _match = HiddenMatch(widget.teamCount, widget.level);
      _card = 0;
      _reset();
    });
  }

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
      child: _phase == _Phase.result ? _buildResult() : _buildCard(),
    );
  }

  Widget _buildCard() {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cardCount(_card + 1, _match.rounds.length)),
        actions: [
          if (_phase == _Phase.playing && !_allOpen && !_paused)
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
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                SizedBox(height: 52, child: Center(child: _header())),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Center(child: _picture()),
                  ),
                ),
                // Alto fijo: la carta no cambia de tamaño al responder.
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SizedBox(height: 188, child: _controls()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    final l10n = context.l10n;
    if (_shown) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            l10n.cardName(_round.card),
            style: const TextStyle(
              fontFamily: displayFont,
              fontSize: 32,
              color: AppColors.ink,
            ),
          ),
        ),
      );
    }
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        spacing: 12,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              l10n.points(HiddenRound.pointsFor(_opened)),
              style: const TextStyle(
                fontFamily: displayFont,
                fontSize: 26,
                color: AppColors.onGold,
              ),
            ),
          ),
          if (_phase == _Phase.playing && _allOpen)
            TextButton(onPressed: _nobody, child: Text(l10n.nobodyKnows)),
        ],
      ),
    );
  }

  Widget _picture() {
    final picture = HiddenPicture(
      key: ValueKey(_round),
      round: _round,
      // En pausa se tapa: nadie gana tiempo mirando.
      opened: _shown
          ? HiddenRound.tiles
          : _paused
          ? 0
          : _opened,
      clear: _shown || _allOpen,
      clearing: _shown
          ? const Duration(milliseconds: 700)
          : const Duration(seconds: 8),
    );
    if (!_paused) return picture;
    return Stack(
      alignment: Alignment.center,
      children: [
        picture,
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.onGold,
          ),
          onPressed: () => setState(_openTiles),
          icon: const Icon(Icons.play_arrow),
          label: Text(_opened == 0 ? context.l10n.start : context.l10n.resume),
        ),
      ],
    );
  }

  Widget _controls() => switch (_phase) {
    _Phase.playing => _buzzers(),
    _Phase.answering => _answer(),
    _Phase.judging => _verdict(),
    _ => _score(),
  };

  Widget _buzzers() {
    final teams = _match.teams;
    // Cuatro botones van en dos filas.
    final rows = teams.length == 4
        ? [teams.sublist(0, 2), teams.sublist(2)]
        : [teams];
    return Column(
      spacing: 10,
      children: [
        for (final row in rows)
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                for (final team in row) Expanded(child: _buzzer(team)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buzzer(CharadesTeam team) {
    final enabled = !_paused && !_out.contains(team);
    return Listener(
      // Cuenta el primer dedo que baja, no el que se levanta antes.
      onPointerDown: enabled ? (_) => _buzz(team) : null,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: team.fill,
          foregroundColor: team.onFill,
          disabledBackgroundColor: team.fill.withValues(alpha: 0.2),
          padding: const EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: enabled ? () => _buzz(team) : null,
        child: Text(
          context.l10n.teamName(team),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, height: 1.15),
        ),
      ),
    );
  }

  Widget _answer() {
    final l10n = context.l10n;
    final team = _team!;
    final free = _lock == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: team.fill,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l10n.teamName(team),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: team.onFill,
                    ),
                  ),
                ),
              ),
              Text(
                '$_left',
                semanticsLabel: l10n.seconds(_left),
                style: TextStyle(
                  fontFamily: displayFont,
                  fontSize: 30,
                  color: team.onFill,
                ),
              ),
            ],
          ),
        ),
        if (_round.options.isEmpty) ...[
          Expanded(
            child: Center(
              child: Text(
                l10n.sayName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.25,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 60,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.onGold,
              ),
              onPressed: free ? _showCard : null,
              child: Text(l10n.seeCard),
            ),
          ),
        ] else
          for (final i in [0, 2])
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 10,
                children: [
                  for (final card in _round.options.skip(i).take(2))
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.ink,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        onPressed: free && !_wrong.contains(card)
                            ? () => _choose(card)
                            : null,
                        child: Text(
                          l10n.cardName(card),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 17, height: 1.1),
                        ),
                      ),
                    ),
                ],
              ),
            ),
      ],
    );
  }

  Widget _verdict() {
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Text(
              l10n.teamGuessed(l10n.teamName(_team!)),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: displayFont,
                fontSize: 24,
                height: 1.1,
                color: _team!.text,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 76,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.ink,
                  ),
                  onPressed: () => _judge(right: false),
                  child: Text(l10n.guessWrong, textAlign: TextAlign.center),
                ),
              ),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.onGold,
                  ),
                  onPressed: () => _judge(right: true),
                  icon: const Icon(Icons.check),
                  label: Text(l10n.guessRight),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _score() {
    final l10n = context.l10n;
    final points = l10n.points(HiddenRound.pointsFor(_opened));
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Text(
              switch (_right) {
                true => '${l10n.teamName(_team!)}: +$points',
                false => l10n.rivalsScore,
                null => l10n.nobodyScored,
              },
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                height: 1.15,
                fontWeight: FontWeight.w700,
                color: _right == true ? _team!.text : AppColors.ink,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 52,
          child: Row(
            spacing: 8,
            children: [
              for (final (i, team) in _match.teams.indexed)
                Expanded(
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: team.fill,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_match.scores[i]}',
                      semanticsLabel:
                          '${l10n.teamName(team)}: '
                          '${l10n.points(_match.scores[i])}',
                      style: TextStyle(
                        fontFamily: displayFont,
                        fontSize: 30,
                        color: team.onFill,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 60,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.onGold,
            ),
            onPressed: _nextCard,
            child: Text(
              _card == _match.rounds.length - 1
                  ? l10n.seeResult
                  : l10n.nextCard,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResult() {
    final l10n = context.l10n;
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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: WinnerTowers(match: _match),
        ),
      ),
    );
  }
}
