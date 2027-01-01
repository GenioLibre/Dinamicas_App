import 'dart:async';

import 'package:flutter/material.dart';

import '../impostor/game.dart';
import '../l10n/l10n.dart';
import '../sounds.dart';
import '../theme.dart';
import '../widgets/confirm_leave.dart';
import '../widgets/fitted_word.dart';
import '../widgets/game_body.dart';
import '../widgets/player_avatar.dart';

enum _Phase { pass, secret, clues, talk, vote, verdict, lastChance, result }

/// Tiempo para discutir antes de votar.
const _talkSeconds = 60;

class ImpostorPage extends StatefulWidget {
  final List<String> names;
  final int impostorCount;

  /// Si el impostor ve la categoría.
  final bool showHint;
  final List<SecretWord> words;

  /// Partida ya repartida, para las pruebas.
  final ImpostorGame? game;

  const ImpostorPage({
    super.key,
    required this.names,
    required this.impostorCount,
    required this.showHint,
    required this.words,
    this.game,
  });

  @override
  State<ImpostorPage> createState() => _ImpostorPageState();
}

class _ImpostorPageState extends State<ImpostorPage>
    with WidgetsBindingObserver {
  /// Pausa antes de revelar si era el impostor.
  static const _suspense = Duration(milliseconds: 1800);

  /// Tras esconder, un doble toque no debe mostrar la palabra del siguiente.
  static const _handOver = Duration(milliseconds: 700);

  late ImpostorGame _game = widget.game ?? _newGame();
  late SecretWord _secret = pickSecret(widget.words);
  _Phase _phase = _Phase.pass;

  /// A quién le toca ver su palabra.
  int _viewer = 0;
  int? _voted;
  bool _revealed = false;
  int _left = 0;
  Timer? _timer;

  bool get _paused => _phase == _Phase.talk && _timer == null;

  ImpostorGame _newGame() => ImpostorGame(
    players: widget.names.length,
    impostorCount: widget.impostorCount,
  );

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
    if (state == AppLifecycleState.resumed) return;
    _pause();
    // Si alguien sale con su palabra a la vista, se esconde.
    if (_phase == _Phase.secret) _go(_Phase.pass);
  }

  void _go(_Phase phase) => setState(() => _phase = phase);

  void _hideSecret() {
    setState(() {
      _viewer++;
      _phase = _viewer < widget.names.length ? _Phase.pass : _Phase.clues;
      _timer = Timer(_handOver, () => setState(() => _timer = null));
    });
  }

  void _startTalk() {
    setState(() {
      _left = _talkSeconds;
      _phase = _Phase.talk;
      _runTimer();
    });
  }

  void _runTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _left--);
      if (_left <= 0) {
        playSound(Sound.timeUp);
        _startVote();
      } else if (_left <= tickSeconds) {
        playSound(Sound.tick);
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _pause() {
    if (_phase == _Phase.talk && _timer != null) setState(_stopTimer);
  }

  void _startVote() {
    setState(() {
      _stopTimer();
      _voted = null;
      _phase = _Phase.vote;
    });
  }

  void _voteOut() {
    setState(() {
      _game.eliminate(_voted!);
      _revealed = false;
      _phase = _Phase.verdict;
      _timer = Timer(_suspense, () {
        playSound(
          _game.impostors.contains(_voted) ? Sound.achievement : Sound.wrong,
        );
        setState(() {
          _timer = null;
          _revealed = true;
        });
      });
    });
  }

  void _nextRound() {
    setState(() {
      _game.nextRound();
      _phase = _Phase.clues;
    });
  }

  void _showResult({bool guessed = false}) {
    playSound(Sound.win);
    setState(() {
      _game.guessed = guessed;
      _phase = _Phase.result;
    });
  }

  void _playAgain() {
    setState(() {
      _game = _newGame();
      _secret = pickSecret(widget.words);
      _viewer = 0;
      _phase = _Phase.pass;
    });
  }

  Future<void> _askExit() async {
    _pause();
    final leave = await confirmLeave(context, context.l10n.leaveImpostor);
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
        _Phase.pass => _buildPass(),
        _Phase.secret => _buildSecret(),
        _Phase.clues => _buildClues(),
        _Phase.talk => _buildTalk(),
        _Phase.vote => _buildVote(),
        _Phase.verdict => _buildVerdict(),
        _Phase.lastChance => _buildLastChance(),
        _Phase.result => _buildResult(),
      },
    );
  }

  Widget _buildPass() {
    final l10n = context.l10n;
    final name = widget.names[_viewer];
    return _screen(
      title: '${_viewer + 1} / ${widget.names.length}',
      button: _button(l10n.seeSecret, () {
        if (_timer == null) _go(_Phase.secret);
      }),
      children: [
        _note(l10n.passTo),
        const SizedBox(height: 20),
        PlayerAvatar(index: _viewer, name: name, radius: 44),
        const SizedBox(height: 12),
        _title(name),
        const SizedBox(height: 12),
        _note(l10n.onlyYou),
      ],
    );
  }

  /// Igual para todos en forma y color: de lejos no se nota quién es quién.
  Widget _buildSecret() {
    final l10n = context.l10n;
    final impostor = _game.impostors.contains(_viewer);
    final partner = _game.impostors.where((player) => player != _viewer);
    final category = l10n.categoryIs(l10n.scrambleCategory(_secret.category));
    return _screen(
      title: widget.names[_viewer],
      button: _button(l10n.hideSecret, _hideSecret),
      children: [
        if (!impostor) ...[
          _note(l10n.yourWord),
          const SizedBox(height: 12),
          FittedWord(_secret.text),
          const SizedBox(height: 16),
          _note(category),
        ] else ...[
          _note(l10n.pretend),
          const SizedBox(height: 12),
          _title(l10n.youAreImpostor, color: AppColors.ink),
          const SizedBox(height: 16),
          if (widget.showHint) _note(category),
          if (partner.isNotEmpty)
            _note(l10n.yourPartner(widget.names[partner.first])),
        ],
      ],
    );
  }

  Widget _buildClues() {
    final l10n = context.l10n;
    return _screen(
      title: l10n.roundNumber(_game.round),
      button: _button(l10n.startTalk, () {
        if (_timer == null) _startTalk();
      }),
      children: [
        _note(l10n.giveClues),
        const SizedBox(height: 16),
        for (final (i, player) in _game.order.indexed)
          _playerTile(player, order: '${i + 1}'),
      ],
    );
  }

  Widget _buildTalk() {
    final l10n = context.l10n;
    final urgent = _left <= 10;
    return _screen(
      title: l10n.roundNumber(_game.round),
      actions: [
        IconButton(
          tooltip: _paused ? l10n.resume : l10n.pause,
          onPressed: _paused ? () => setState(_runTimer) : _pause,
          icon: Icon(_paused ? Icons.play_arrow : Icons.pause),
        ),
      ],
      button: _button(l10n.voteNow, _startVote),
      children: [
        _title(l10n.whoIsIt),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          decoration: BoxDecoration(
            color: urgent ? AppColors.gold : AppColors.surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            '${_left ~/ 60}:${'${_left % 60}'.padLeft(2, '0')}',
            semanticsLabel: l10n.seconds(_left),
            style: TextStyle(
              fontFamily: displayFont,
              fontSize: 68,
              height: 1.1,
              color: urgent ? AppColors.onGold : AppColors.ink,
            ),
          ),
        ),
        const SizedBox(height: 24),
        _note(l10n.talkNow),
      ],
    );
  }

  Widget _buildVote() {
    final l10n = context.l10n;
    final voted = _voted;
    return _screen(
      title: l10n.voteTitle,
      button: _button(
        voted == null ? l10n.choosePlayer : l10n.voteOut(widget.names[voted]),
        voted == null ? null : _voteOut,
      ),
      secondary: TextButton(onPressed: _nextRound, child: Text(l10n.nobodyOut)),
      children: [
        _note(l10n.voteHelp),
        const SizedBox(height: 16),
        for (final player in _game.alive)
          _playerTile(
            player,
            selected: player == voted,
            onTap: () => setState(() => _voted = player),
          ),
      ],
    );
  }

  Widget _buildVerdict() {
    final l10n = context.l10n;
    final name = widget.names[_voted!];
    final caught = _game.impostors.contains(_voted);
    final (label, action) = _game.allCaught
        ? (l10n.lastChance, () => _go(_Phase.lastChance))
        : _game.survived
        ? (l10n.seeWinner, _showResult)
        : (l10n.nextRound, _nextRound);
    return _screen(
      dark: true,
      title: l10n.roundNumber(_game.round),
      button: _button(label, _revealed ? action : null),
      children: [
        PlayerAvatar(index: _voted!, name: name, radius: 44),
        const SizedBox(height: 12),
        _title(name, color: Colors.white),
        const SizedBox(height: 16),
        AnimatedOpacity(
          opacity: _revealed ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: Column(
            children: [
              Text(
                // Antes de tiempo no hay nada que leer, ni en voz alta.
                !_revealed
                    ? ''
                    : caught
                    ? l10n.wasImpostor
                    : l10n.wasInnocent,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: displayFont,
                  fontSize: 30,
                  height: 1.15,
                  color: AppColors.gold,
                ),
              ),
              const SizedBox(height: 16),
              _note(l10n.playersLeft(_game.alive.length), color: Colors.white),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLastChance() {
    final l10n = context.l10n;
    return _screen(
      dark: true,
      title: l10n.lastChance,
      button: _button(l10n.guessRight, () => _showResult(guessed: true)),
      secondary: TextButton(
        style: TextButton.styleFrom(foregroundColor: Colors.white),
        onPressed: _showResult,
        child: Text(l10n.guessWrong),
      ),
      children: [
        PlayerAvatar(index: _voted!, name: widget.names[_voted!], radius: 44),
        const SizedBox(height: 20),
        Text(
          l10n.lastChanceHelp(widget.names[_voted!]),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            height: 1.3,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildResult() {
    final l10n = context.l10n;
    final count = _game.impostors.length;
    return _screen(
      title: l10n.result,
      button: _button(l10n.playAgain, _playAgain),
      children: [
        const Icon(Icons.emoji_events, size: 64, color: AppColors.gold),
        _title(_game.impostorsWin ? l10n.impostorWins(count) : l10n.groupWins),
        const SizedBox(height: 28),
        _note(l10n.impostorWas(count)),
        const SizedBox(height: 8),
        for (final player in _game.impostors) _playerTile(player),
        const SizedBox(height: 20),
        _note(l10n.yourWord),
        const SizedBox(height: 4),
        FittedWord(_secret.text),
      ],
    );
  }

  Widget _screen({
    required String title,
    required Widget button,
    required List<Widget> children,
    Widget? secondary,
    List<Widget>? actions,
    bool dark = false,
  }) {
    final background = dark ? AppColors.purpleDeep : Colors.white;
    final foreground = dark ? Colors.white : AppColors.ink;
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: foreground,
        title: Text(
          title,
          style: TextStyle(
            fontFamily: displayFont,
            fontSize: 22,
            color: foreground,
          ),
        ),
        actions: actions,
      ),
      body: GameBody(
        button: button,
        secondary: secondary,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(children: children),
          ),
        ),
      ),
    );
  }

  Widget _button(String label, VoidCallback? onPressed) => FilledButton(
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.gold,
      foregroundColor: AppColors.onGold,
      disabledBackgroundColor: _phase == _Phase.verdict ? Colors.white12 : null,
      disabledForegroundColor: _phase == _Phase.verdict
          ? Colors.transparent
          : null,
    ),
    onPressed: onPressed,
    child: Text(label),
  );

  Widget _title(String text, {Color color = AppColors.purple}) => Text(
    text,
    textAlign: TextAlign.center,
    style: TextStyle(
      fontFamily: displayFont,
      fontSize: 40,
      height: 1.1,
      color: color,
    ),
  );

  Widget _note(String text, {Color color = AppColors.inkSoft}) => Text(
    text,
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 19,
      height: 1.3,
      fontWeight: FontWeight.w500,
      color: color,
    ),
  );

  Widget _playerTile(
    int player, {
    String? order,
    bool selected = false,
    VoidCallback? onTap,
  }) {
    final name = widget.names[player];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? AppColors.lilac : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: selected
              ? const BorderSide(color: AppColors.purple, width: 2)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          selected: selected,
          selectedColor: AppColors.ink,
          onTap: onTap,
          leading: PlayerAvatar(index: player, name: name),
          title: Text(
            name,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          trailing: order == null
              ? null
              : Text(
                  order,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontSize: 22,
                    color: AppColors.inkSoft,
                  ),
                ),
        ),
      ),
    );
  }
}
