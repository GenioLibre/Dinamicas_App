import 'package:flutter/material.dart';

import '../impostor/game.dart';
import '../l10n/l10n.dart';
import '../models/saved_game.dart';
import '../theme.dart';
import '../unscramble/puzzle.dart';
import '../widgets/category_picker.dart';
import '../widgets/game_body.dart';
import '../widgets/player_avatar.dart';
import '../widgets/how_to_play.dart';
import 'impostor_page.dart';

class ImpostorSetupPage extends StatefulWidget {
  const ImpostorSetupPage({super.key});

  @override
  State<ImpostorSetupPage> createState() => _ImpostorSetupPageState();
}

class _ImpostorSetupPageState extends State<ImpostorSetupPage> {
  late final List<TextEditingController> _names;
  int _impostors = 1;
  int _minutes = 2;
  bool _hint = SavedGame.impostorHint;
  final Set<ScrambleCategory> _categories = {
    for (final category in ScrambleCategory.values)
      if (!SavedGame.impostorSkipped.contains(category.name)) category,
  };

  @override
  void initState() {
    super.initState();
    final saved = SavedGame.playerNames;
    _names = [
      for (final name in saved.isEmpty ? List.filled(4, '') : saved)
        TextEditingController(text: name),
    ];
  }

  @override
  void dispose() {
    for (final name in _names) {
      name.dispose();
    }
    super.dispose();
  }

  String _nameOf(int i) {
    final name = _names[i].text.trim();
    return name.isEmpty ? context.l10n.playerNumber(i + 1) : name;
  }

  void _remove(int i) {
    final removed = _names[i];
    setState(() {
      _names.removeAt(i);
      if (_names.length < ImpostorGame.minForTwo) _impostors = 1;
    });
    // El campo aún lo usa hasta que se redibuja.
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
  }

  void _saveCategories() {
    setState(() {});
    SavedGame.impostorSkipped = {
      for (final category in ScrambleCategory.values)
        if (!_categories.contains(category)) category.name,
    };
  }

  void _start() {
    FocusScope.of(context).unfocus();
    SavedGame.playerNames = [for (final name in _names) name.text.trim()];
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ImpostorPage(
          names: [for (var i = 0; i < _names.length; i++) _nameOf(i)],
          impostorCount: _impostors,
          minutes: _minutes,
          showHint: _hint,
          words: secretWords(context.l10n.localeName, _categories),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final two = _names.length >= ImpostorGame.minForTwo;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.impostorTitle),
        actions: [
          HowToPlayButton(
            id: 'impostor',
            title: l10n.impostorTitle,
            steps: l10n.impostorSteps,
            goal: l10n.impostorGoal,
            tip: l10n.impostorTip,
          ),
        ],
      ),
      body: GameBody(
        button: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.onGold,
          ),
          onPressed: _categories.isEmpty ? null : _start,
          child: Text(_categories.isEmpty ? l10n.chooseCategory : l10n.start),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _heading('${l10n.players} (${_names.length})'),
              for (var i = 0; i < _names.length; i++) _playerRow(i),
              if (_names.length < ImpostorGame.maxPlayers)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () =>
                        setState(() => _names.add(TextEditingController())),
                    icon: const Icon(Icons.person_add),
                    label: Text(l10n.addPlayer),
                  ),
                ),
              _heading(l10n.impostors),
              SegmentedButton<int>(
                showSelectedIcon: false,
                segments: [
                  const ButtonSegment(value: 1, label: Text('1')),
                  ButtonSegment(value: 2, label: const Text('2'), enabled: two),
                ],
                selected: {_impostors},
                onSelectionChanged: (value) =>
                    setState(() => _impostors = value.first),
              ),
              if (!two)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    l10n.twoNeeds(ImpostorGame.minForTwo),
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ),
              _heading(l10n.talkTime),
              SegmentedButton<int>(
                showSelectedIcon: false,
                segments: [
                  for (final minutes in const [1, 2, 3])
                    ButtonSegment(value: minutes, label: Text('$minutes min')),
                ],
                selected: {_minutes},
                onSelectionChanged: (value) =>
                    setState(() => _minutes = value.first),
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AppColors.purple,
                title: Text(
                  l10n.impostorHint,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  l10n.impostorHintDetail,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.inkSoft,
                  ),
                ),
                value: _hint,
                onChanged: (value) =>
                    setState(() => SavedGame.impostorHint = _hint = value!),
              ),
              CategoryPicker(selected: _categories, onChanged: _saveCategories),
            ],
          ),
        ),
      ),
    );
  }

  Widget _playerRow(int i) => Padding(
    key: ObjectKey(_names[i]),
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      spacing: 10,
      children: [
        PlayerAvatar(index: i, name: _nameOf(i)),
        Expanded(
          child: TextField(
            controller: _names[i],
            maxLength: 14,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: context.l10n.playerNumber(i + 1),
              counterText: '',
              isDense: true,
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        if (_names.length > ImpostorGame.minPlayers)
          IconButton(
            tooltip: context.l10n.removePlayer,
            onPressed: () => _remove(i),
            icon: const Icon(Icons.close),
          ),
      ],
    ),
  );

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Text(
      text,
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
    ),
  );
}
