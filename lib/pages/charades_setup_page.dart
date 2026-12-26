import 'package:flutter/material.dart';

import '../charades/match.dart';
import '../charades/words.dart';
import '../theme.dart';
import 'charades_page.dart';

class CharadesSetupPage extends StatefulWidget {
  const CharadesSetupPage({super.key});

  @override
  State<CharadesSetupPage> createState() => _CharadesSetupPageState();
}

class _CharadesSetupPageState extends State<CharadesSetupPage> {
  int _teams = 2;
  int _seconds = 60;
  CharadesLevel _level = CharadesLevel.easy;
  final Set<CharadesCategory> _categories = {...charadesCategories};

  void _start() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CharadesPage(
          teamCount: _teams,
          seconds: _seconds,
          deck: WordDeck(_categories.toList(), _level),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Charada')),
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
                      const Text(
                        'Uno actúa sin hablar y su equipo adivina. '
                        'Son ${CharadesMatch.rounds} rondas.',
                        style: TextStyle(
                          fontSize: 17,
                          height: 1.3,
                          fontWeight: FontWeight.w500,
                          color: AppColors.inkSoft,
                        ),
                      ),
                      const _Heading('Equipos'),
                      _choice(
                        const {2: '2', 3: '3', 4: '4'},
                        _teams,
                        (value) => _teams = value,
                      ),
                      const _Heading('Tiempo por turno'),
                      _choice(
                        const {30: '30 s', 60: '60 s', 90: '90 s'},
                        _seconds,
                        (value) => _seconds = value,
                      ),
                      const _Heading('Dificultad'),
                      _choice(
                        {
                          for (final level in CharadesLevel.values)
                            level: level.label,
                        },
                        _level,
                        (value) => _level = value,
                      ),
                      const _Heading('Categorías'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          for (final category in charadesCategories)
                            FilterChip(
                              label: Text(category.title),
                              selected: _categories.contains(category),
                              onSelected: (selected) => setState(() {
                                selected
                                    ? _categories.add(category)
                                    : _categories.remove(category);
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
                        backgroundColor: AppColors.charades,
                      ),
                      onPressed: _categories.isEmpty ? null : _start,
                      child: Text(
                        _categories.isEmpty ? 'Elige una categoría' : 'Empezar',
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
