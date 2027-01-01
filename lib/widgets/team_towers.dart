import 'dart:math';

import 'package:flutter/material.dart';

import '../charades/match.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import 'tower.dart';

/// Una torre por equipo, un piso por punto, todas a la misma escala.
class TeamTowers extends StatelessWidget {
  final TeamScores match;

  const TeamTowers({super.key, required this.match});

  static const _trophy = 40.0;

  @override
  Widget build(BuildContext context) {
    final winners = match.winners;
    final highest = match.scores.reduce(max);
    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              final scale = min(
                0.6,
                min(
                  (box.maxWidth / match.teams.length - 12) / Tower.width,
                  max(0, box.maxHeight - _trophy) / Tower.heightOf(highest),
                ),
              );
              // Suben a la vez: la más baja se detiene primero.
              return TweenAnimationBuilder<double>(
                tween: Tween(
                  begin: MediaQuery.disableAnimationsOf(context) ? 1 : 0,
                  end: 1,
                ),
                duration: const Duration(milliseconds: 1600),
                curve: Curves.easeOut,
                builder: (_, rise, _) => Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final (i, team) in match.teams.indexed)
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (winners.length == 1 && winners.single == team)
                              const Icon(
                                Icons.emoji_events,
                                size: _trophy,
                                color: AppColors.gold,
                              ),
                            _tower(
                              team,
                              match.scores[i],
                              scale,
                              rise * highest,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (i, team) in match.teams.indexed)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${match.scores[i]}',
                      semanticsLabel: context.l10n.points(match.scores[i]),
                      style: TextStyle(
                        fontFamily: displayFont,
                        fontSize: 34,
                        height: 1.1,
                        color: team.text,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        context.l10n.teamName(team),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _tower(CharadesTeam team, int score, double scale, double risen) {
    final shown = score == 0 ? 1.0 : min(1.0, risen / score);
    return ClipRect(
      child: Align(
        alignment: Alignment.bottomCenter,
        heightFactor: shown,
        child: SizedBox(
          width: Tower.width * scale,
          height: Tower.heightOf(score) * scale,
          child: FittedBox(
            child: Tower(
              floors: score,
              color: team.fill,
              windowColor: team.onFill,
            ),
          ),
        ),
      ),
    );
  }
}

/// Quién ganó, sobre las torres de todos.
class WinnerTowers extends StatelessWidget {
  final TeamScores match;

  const WinnerTowers({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final winners = match.winners;
    final tie = winners.length > 1;
    return Column(
      children: [
        Text(
          tie ? l10n.tie : l10n.winner(l10n.teamName(winners.single)),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: displayFont,
            fontSize: 40,
            height: 1.05,
            color: tie ? AppColors.ink : winners.single.text,
          ),
        ),
        const SizedBox(height: 12),
        Expanded(child: TeamTowers(match: match)),
      ],
    );
  }
}
