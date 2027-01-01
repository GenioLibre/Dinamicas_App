import 'package:flutter/material.dart';

import '../charades/match.dart';
import '../charades/words.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/how_to_play.dart';
import 'charades_page.dart';

class CharadesSetupPage extends StatefulWidget {
  const CharadesSetupPage({super.key});

  @override
  State<CharadesSetupPage> createState() => _CharadesSetupPageState();
}

class _CharadesSetupPageState extends State<CharadesSetupPage> {
  int _teams = 2;
  int _seconds = 60;
  bool _limitPasses = false;
  int _passes = 3;
  CharadesLevel _level = CharadesLevel.easy;
  final Set<int> _categories = {
    for (var i = 0; i < charadesCategories.length; i++) i,
  };

  void _start() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CharadesPage(
          teamCount: _teams,
          seconds: _seconds,
          maxPasses: _limitPasses ? _passes : null,
          deck: WordDeck([
            for (final i in _categories) context.l10n.charadesCategories[i],
          ], _level),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.charadesTitle),
        actions: [
          HowToPlayButton(
            id: 'charada',
            title: context.l10n.charadesTitle,
            steps: context.l10n.charadesSteps,
            goal: context.l10n.charadesGoal(CharadesMatch.rounds),
            tip: context.l10n.charadesTip,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    children: [
                      _Heading(context.l10n.teams),
                      _choice(
                        const {2: '2', 3: '3', 4: '4'},
                        _teams,
                        (value) => _teams = value,
                      ),
                      _Heading(context.l10n.turnTime),
                      _choice(
                        const {60: '1 min', 180: '3 min', 300: '5 min'},
                        _seconds,
                        (value) => _seconds = value,
                      ),
                      const SizedBox(height: 12),
                      _passLimit(),
                      _Heading(context.l10n.difficulty),
                      _choice(
                        {
                          for (final level in CharadesLevel.values)
                            level: context.l10n.levelName(level),
                        },
                        _level,
                        (value) => _level = value,
                      ),
                      _Heading(context.l10n.categories),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          for (final (i, category)
                              in context.l10n.charadesCategories.indexed)
                            FilterChip(
                              label: Text(category.title),
                              selected: _categories.contains(i),
                              onSelected: (selected) => setState(() {
                                selected
                                    ? _categories.add(i)
                                    : _categories.remove(i);
                              }),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.onGold,
                      ),
                      onPressed: _categories.isEmpty ? null : _start,
                      child: Text(
                        _categories.isEmpty
                            ? context.l10n.chooseCategory
                            : context.l10n.start,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _passLimit() {
    final l10n = context.l10n;
    return Column(
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          activeTrackColor: AppColors.purple,
          title: Text(
            l10n.limitPasses,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          value: _limitPasses,
          onChanged: (value) => setState(() => _limitPasses = value),
        ),
        if (_limitPasses)
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.passesPerTurn,
                  style: const TextStyle(fontSize: 17),
                ),
              ),
              IconButton.filledTonal(
                tooltip: l10n.fewer,
                onPressed: _passes > 1 ? () => setState(() => _passes--) : null,
                icon: const Icon(Icons.remove),
              ),
              SizedBox(
                width: 56,
                child: Text(
                  '$_passes',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: displayFont, fontSize: 28),
                ),
              ),
              IconButton.filledTonal(
                tooltip: l10n.more,
                onPressed: _passes < 10
                    ? () => setState(() => _passes++)
                    : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
      ],
    );
  }

  Widget _choice<T>(
    Map<T, String> options,
    T value,
    void Function(T) onChanged,
  ) {
    return SegmentedButton<T>(
      showSelectedIcon: false,
      segments: [
        for (final MapEntry(:key, value: label) in options.entries)
          ButtonSegment(value: key, label: Text(label)),
      ],
      selected: {value},
      onSelectionChanged: (selection) =>
          setState(() => onChanged(selection.first)),
    );
  }
}

class _Heading extends StatelessWidget {
  final String text;

  const _Heading(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 10),
    child: Text(
      text,
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
    ),
  );
}
