import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../memory/match.dart';
import '../theme.dart';
import '../widgets/game_body.dart';
import '../widgets/how_to_play.dart';
import '../widgets/setup_choice.dart';
import 'memory_page.dart';

class MemorySetupPage extends StatefulWidget {
  const MemorySetupPage({super.key});

  @override
  State<MemorySetupPage> createState() => _MemorySetupPageState();
}

class _MemorySetupPageState extends State<MemorySetupPage> {
  int _players = 2;
  MemorySize _size = MemorySize.small;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.memoryTitle),
        actions: [
          HowToPlayButton(
            id: 'memoria',
            title: l10n.memoryTitle,
            steps: l10n.memorySteps,
            goal: l10n.memoryGoal,
            tip: l10n.memoryTip,
          ),
        ],
      ),
      body: GameBody(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.onGold,
          ),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MemoryPage(teamCount: _players, size: _size),
            ),
          ),
          child: Text(l10n.start),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            SetupHeading(l10n.memoryPlayers),
            SetupChoice(
              options: const {1: '1', 2: '2', 3: '3', 4: '4'},
              value: _players,
              onChanged: (value) => setState(() => _players = value),
            ),
            SetupHeading(l10n.memoryPairs),
            SetupChoice(
              options: {
                for (final size in MemorySize.values) size: '${size.pairs}',
              },
              value: _size,
              onChanged: (value) => setState(() => _size = value),
            ),
          ],
        ),
      ),
    );
  }
}
