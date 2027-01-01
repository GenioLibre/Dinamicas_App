import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../charades/match.dart';
import '../l10n/l10n.dart';
import '../memory/match.dart';
import '../models/card.dart';
import '../models/saved_game.dart';
import '../sounds.dart';
import '../theme.dart';
import '../widgets/confirm_leave.dart';
import '../widgets/game_body.dart';
import '../widgets/loteria_card.dart';
import '../widgets/memory_card.dart';
import '../widgets/team_towers.dart';

class MemoryPage extends StatefulWidget {
  /// Cuánto se ven dos cartas distintas, y la última pareja.
  static const look = Duration(milliseconds: 1200);

  final int teamCount;
  final MemorySize size;

  const MemoryPage({super.key, required this.teamCount, required this.size});

  @override
  State<MemoryPage> createState() => _MemoryPageState();
}

class _MemoryPageState extends State<MemoryPage> {
  late MemoryMatch _match = MemoryMatch(widget.teamCount, widget.size);
  BingoCard? _found;
  bool _result = false;
  bool _newRecord = false;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preload();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Carga las pinturas antes de voltearlas.
  void _preload() {
    for (final card in _match.cards.toSet()) {
      precacheImage(MemoryCard.imageOf(card), context, onError: (_, _) {});
    }
  }

  void _flip(int index) {
    final flip = _match.flip(index);
    if (flip == MemoryFlip.ignored) return;
    setState(
      () => _found = flip == MemoryFlip.pair ? _match.cards[index] : null,
    );
    if (flip == MemoryFlip.pair) playSound(Sound.correct);
    if (flip == MemoryFlip.miss) {
      _timer = Timer(MemoryPage.look, () => setState(_match.hide));
    }
    if (_match.finished) _timer = Timer(MemoryPage.look, _finish);
  }

  void _finish() {
    if (_match.solo) {
      final record = SavedGame.memoryRecord(widget.size.pairs);
      _newRecord = record == null || _match.moves < record;
      if (_newRecord) {
        SavedGame.setMemoryRecord(widget.size.pairs, _match.moves);
      }
    }
    setState(() => _result = true);
    playSound(_match.winners.length == 1 ? Sound.win : Sound.achievement);
  }

  void _playAgain() {
    setState(() {
      _match = MemoryMatch(widget.teamCount, widget.size);
      _found = null;
      _result = false;
    });
    _preload();
  }

  Future<void> _askExit() async {
    final leave = await confirmLeave(context, context.l10n.leaveImpostor);
    if (leave && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _result || _match.moves == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askExit();
      },
      child: _result ? _buildResult() : _buildTable(),
    );
  }

  Widget _buildTable() {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.memoryTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Column(
                children: [
                  if (!_match.solo) SizedBox(height: 48, child: _scores()),
                  SizedBox(
                    height: 44,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _status(),
                          style: TextStyle(
                            fontFamily: displayFont,
                            fontSize: 22,
                            color: _match.solo
                                ? AppColors.purple
                                : _match.team.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: _grid()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// La pareja recién encontrada, o a quién le toca.
  String _status() {
    final l10n = context.l10n;
    if (_found != null) return l10n.cardName(_found!);
    return _match.solo
        ? l10n.memoryMoves(_match.moves)
        : l10n.memoryTurn(l10n.teamName(_match.team));
  }

  Widget _scores() {
    final l10n = context.l10n;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        for (final (i, team) in _match.teams.indexed)
          Expanded(
            child: Container(
              alignment: Alignment.center,
              // Solo el equipo de turno va a todo color.
              decoration: BoxDecoration(
                color: team == _match.team ? team.fill : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_match.scores[i]}',
                semanticsLabel:
                    '${l10n.teamName(team)}: ${l10n.points(_match.scores[i])}',
                style: TextStyle(
                  fontFamily: displayFont,
                  fontSize: 28,
                  color: team == _match.team ? team.onFill : team.text,
                ),
              ),
            ),
          ),
      ],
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
    final card = _match.cards[index];
    final CharadesTeam? owner = _match.owners[index];
    final shown = owner != null || _match.up.contains(index);
    return Semantics(
      button: !shown,
      label: shown
          ? l10n.cardName(card)
          : l10n.cardCount(index + 1, _match.cards.length),
      child: GestureDetector(
        onTap: () => _flip(index),
        child: MemoryCard(
          card: card,
          shown: shown,
          frame: owner == null
              ? null
              : _match.solo
              ? AppColors.gold
              : owner.fill,
        ),
      ),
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
          child: _match.solo ? _soloResult() : WinnerTowers(match: _match),
        ),
      ),
    );
  }

  Widget _soloResult() {
    final l10n = context.l10n;
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            FittedBox(
              child: CardFan(
                cards: _match.cards.toSet().take(5).toList(),
                cardWidth: 100,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.memoryMoves(_match.moves),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: displayFont,
                fontSize: 44,
                height: 1.1,
                color: AppColors.purple,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _newRecord
                  ? l10n.newRecord
                  : l10n.memoryBest(
                      l10n.memoryMoves(
                        SavedGame.memoryRecord(widget.size.pairs) ??
                            _match.moves,
                      ),
                    ),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
