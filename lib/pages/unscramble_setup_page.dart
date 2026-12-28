import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../theme.dart';
import '../unscramble/puzzle.dart';
import 'unscramble_page.dart';

class UnscrambleSetupPage extends StatefulWidget {
  const UnscrambleSetupPage({super.key});

  @override
  State<UnscrambleSetupPage> createState() => _UnscrambleSetupPageState();
}

class _UnscrambleSetupPageState extends State<UnscrambleSetupPage> {
  int _seconds = 30;

  /// Con menos palabras un nivel se repetiría enseguida.
  static const _minWords = 10;

  late final Set<ScrambleCategory> _categories = {
    for (final category in ScrambleCategory.values)
      if (!SavedGame.skippedCategories.contains(category.name)) category,
  };
  bool _showCategory = SavedGame.scrambleCategory;

  void _choose(void Function() change) {
    setState(change);
    SavedGame.skippedCategories = {
      for (final category in ScrambleCategory.values)
        if (!_categories.contains(category)) category.name,
    };
  }

  Future<void> _start(ScrambleLevel level, List<ScrambleWord> words) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UnscramblePage(
          level: level,
          seconds: _seconds,
          showCategory: _showCategory,
          deck: ScrambleDeck(words),
        ),
      ),
    );
    if (mounted) setState(() {}); // El récord pudo cambiar.
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.unscrambleTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Text(
                  l10n.unscrambleRules(UnscramblePage.lives),
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkSoft,
                  ),
                ),
                _heading(l10n.wordTime),
                SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: [
                    for (final seconds in const [10, 20, 30, 50])
                      ButtonSegment(value: seconds, label: Text('$seconds s')),
                  ],
                  selected: {_seconds},
                  onSelectionChanged: (value) =>
                      setState(() => _seconds = value.first),
                ),
                const SizedBox(height: 12),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: AppColors.purple,
                  title: Text(
                    l10n.showCategory,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    l10n.showCategoryDetail,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.inkSoft,
                    ),
                  ),
                  value: _showCategory,
                  onChanged: (value) => setState(
                    () => SavedGame.scrambleCategory = _showCategory = value!,
                  ),
                ),
                _buildCategories(),
                _heading(l10n.chooseLevel),
                for (final level in ScrambleLevel.values) _buildLevel(level),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final l10n = context.l10n;
    final all = _categories.length == ScrambleCategory.values.length;
    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: const EdgeInsets.only(top: 12),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ExpansionTile(
        shape: const Border(),
        tilePadding: const EdgeInsets.fromLTRB(18, 4, 14, 4),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        iconColor: AppColors.purple,
        title: Text(
          l10n.categories,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          l10n.categoryCount(
            _categories.length,
            ScrambleCategory.values.length,
          ),
          style: const TextStyle(fontSize: 15, color: AppColors.inkSoft),
        ),
        children: [
          TextButton(
            onPressed: () => _choose(
              () => all
                  ? _categories.clear()
                  : _categories.addAll(ScrambleCategory.values),
            ),
            child: Text(all ? l10n.selectNone : l10n.selectAll),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final category in ScrambleCategory.values)
                FilterChip(
                  label: Text(l10n.scrambleCategory(category)),
                  selected: _categories.contains(category),
                  onSelected: (selected) => _choose(
                    () => selected
                        ? _categories.add(category)
                        : _categories.remove(category),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevel(ScrambleLevel level) {
    final l10n = context.l10n;
    final words = scrambleWords(
      l10n.localeName,
      level,
      categories: _categories,
    );
    final ready = words.length >= _minWords;
    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        enabled: ready,
        contentPadding: const EdgeInsets.fromLTRB(18, 10, 14, 10),
        title: Text(
          l10n.scrambleLevelName(level),
          style: const TextStyle(fontFamily: displayFont, fontSize: 24),
        ),
        subtitle: Text(
          '${l10n.scrambleLevelDetail(level)}, '
          '${l10n.wordCount(words.length)}\n'
          '${ready ? l10n.record(SavedGame.scrambleRecord(level.name, _seconds)) : l10n.needCategories}',
          style: const TextStyle(
            fontSize: 15,
            height: 1.35,
            fontWeight: FontWeight.w500,
            color: AppColors.inkSoft,
          ),
        ),
        trailing: Icon(
          Icons.play_circle_fill,
          size: 40,
          color: ready
              ? AppColors.purple
              : AppColors.purpleLight.withValues(alpha: .4),
        ),
        onTap: () => _start(level, words),
      ),
    );
  }

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Text(
      text,
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
    ),
  );
}
