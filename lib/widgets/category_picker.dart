import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../unscramble/puzzle.dart';

/// Tarjeta que se abre para marcar categorías de palabras.
class CategoryPicker extends StatelessWidget {
  /// Se modifica al marcar; [onChanged] avisa después.
  final Set<ScrambleCategory> selected;
  final VoidCallback onChanged;

  const CategoryPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  void _change(void Function() change) {
    change();
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final all = selected.length == ScrambleCategory.values.length;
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
          l10n.categoryCount(selected.length, ScrambleCategory.values.length),
          style: const TextStyle(fontSize: 15, color: AppColors.inkSoft),
        ),
        children: [
          TextButton(
            onPressed: () => _change(
              () => all
                  ? selected.clear()
                  : selected.addAll(ScrambleCategory.values),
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
                  selected: selected.contains(category),
                  onSelected: (on) => _change(
                    () =>
                        on ? selected.add(category) : selected.remove(category),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
