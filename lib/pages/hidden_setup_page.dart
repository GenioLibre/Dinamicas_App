import 'package:flutter/material.dart';

import '../hidden_card/match.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/game_body.dart';
import '../widgets/how_to_play.dart';
import '../widgets/setup_choice.dart';
import 'hidden_page.dart';

class HiddenSetupPage extends StatefulWidget {
  const HiddenSetupPage({super.key});

  @override
  State<HiddenSetupPage> createState() => _HiddenSetupPageState();
}

class _HiddenSetupPageState extends State<HiddenSetupPage> {
  int _teams = 2;
  HiddenLevel _level = HiddenLevel.easy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.hiddenTitle),
        actions: [
          HowToPlayButton(
            id: 'oculta',
            title: l10n.hiddenTitle,
            steps: l10n.hiddenSteps(HiddenPage.answerSeconds),
            goal: l10n.hiddenGoal(HiddenMatch.cards),
            tip: l10n.hiddenTip,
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
              builder: (_) => HiddenPage(teamCount: _teams, level: _level),
            ),
          ),
          child: Text(l10n.start),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            SetupHeading(l10n.teams),
            SetupChoice(
              options: const {2: '2', 3: '3', 4: '4'},
              value: _teams,
              onChanged: (value) => setState(() => _teams = value),
            ),
            SetupHeading(l10n.difficulty),
            SetupChoice(
              options: {
                HiddenLevel.easy: l10n.easy,
                HiddenLevel.medium: l10n.medium,
                HiddenLevel.hard: l10n.hard,
              },
              value: _level,
              onChanged: (value) => setState(() => _level = value),
            ),
            const SizedBox(height: 14),
            Text(
              switch (_level) {
                HiddenLevel.easy => l10n.hiddenEasy,
                HiddenLevel.medium => l10n.hiddenMedium,
                HiddenLevel.hard => l10n.hiddenHard,
              },
              style: const TextStyle(
                fontSize: 17,
                height: 1.35,
                fontWeight: FontWeight.w500,
                color: AppColors.inkSoft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
