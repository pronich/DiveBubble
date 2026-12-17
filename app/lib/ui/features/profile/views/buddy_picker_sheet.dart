import 'package:flutter/material.dart';

import '../../../../domain/dive_suggestions.dart';
import '../../../../l10n/app_localizations.dart';
import 'buddy_chip.dart';

/// Ticks any number of buddies at once; returns the new list, or null when dismissed.
Future<List<String>?> showBuddyPicker(
  BuildContext context, {
  required BuddyGroups groups,
  required List<String> selected,
}) => showModalBottomSheet<List<String>>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) => _BuddyPicker(groups: groups, selected: selected),
);

class _BuddyPicker extends StatefulWidget {
  const _BuddyPicker({required this.groups, required this.selected});

  final BuddyGroups groups;
  final List<String> selected;

  @override
  State<_BuddyPicker> createState() => _BuddyPickerState();
}

class _BuddyPickerState extends State<_BuddyPicker> {
  final _search = TextEditingController();
  late final List<String> _selected = [...widget.selected];

  bool get _isEmpty => widget.groups.recent.isEmpty && widget.groups.frequent.isEmpty && widget.groups.others.isEmpty;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _isSelected(String name) => _selected.any((s) => s.toLowerCase() == name.toLowerCase());

  void _toggle(String name) => setState(() {
    if (_isSelected(name)) {
      _selected.removeWhere((s) => s.toLowerCase() == name.toLowerCase());
    } else {
      _selected.add(name);
    }
    // Ready for the next name straight away.
    _search.clear();
  });

  void _submitTyped(String text) {
    final name = text.trim();
    if (name.isEmpty) return;
    final found = searchBuddies(widget.groups, name);
    // Enter takes the only match, so "ma" is enough for Mark.
    _toggle(found.length == 1 ? found.single.name : name);
  }

  void _done() {
    // A new name left in the field was meant to be added; one that finds somebody was only a search.
    final typed = _search.text.trim();
    if (typed.isNotEmpty && !_isSelected(typed) && searchBuddies(widget.groups, typed).isEmpty) _selected.add(typed);
    Navigator.of(context).pop(_selected);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final query = _search.text.trim();
    return FractionallySizedBox(
      heightFactor: 0.92,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: TextField(
                  controller: _search,
                  autofocus: _isEmpty,
                  maxLength: 60,
                  textCapitalization: TextCapitalization.words,
                  autocorrect: false,
                  decoration: InputDecoration(
                    hintText: l10n.searchOrAddBuddyHint,
                    prefixIcon: const Icon(Icons.search),
                    counterText: '',
                  ),
                  onChanged: (_) => setState(() {}),
                  onSubmitted: _submitTyped,
                ),
              ),
              if (_selected.isNotEmpty)
                SizedBox(
                  height: 52,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    itemCount: _selected.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) => InputChip(
                      label: Text(_selected[i]),
                      onDeleted: () => setState(() => _selected.removeAt(i)),
                    ),
                  ),
                ),
              Expanded(
                child: ListView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  children: query.isEmpty ? _allGroups(l10n) : _searchResults(l10n, query),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(onPressed: _done, child: Text(l10n.done)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _allGroups(AppLocalizations l10n) => [
    for (final (title, buddies) in [
      (l10n.recentBuddiesLabel, widget.groups.recent),
      (l10n.frequentBuddiesLabel, widget.groups.frequent),
      (l10n.otherBuddiesLabel, widget.groups.others),
    ])
      if (buddies.isNotEmpty) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ),
        for (final buddy in buddies) _row(l10n, buddy),
      ],
  ];

  List<Widget> _searchResults(AppLocalizations l10n, String query) {
    final found = searchBuddies(widget.groups, query);
    final exact = found.any((b) => b.name.toLowerCase() == query.toLowerCase()) || _isSelected(query);
    return [
      for (final buddy in found) _row(l10n, buddy),
      if (!exact)
        ListTile(
          leading: const SizedBox(width: 36, child: Icon(Icons.person_add_alt_1_outlined)),
          title: Text(l10n.addBuddyNamed(query)),
          onTap: () => _toggle(query),
        ),
    ];
  }

  Widget _row(AppLocalizations l10n, KnownBuddy buddy) => CheckboxListTile(
    value: _isSelected(buddy.name),
    onChanged: (_) => _toggle(buddy.name),
    secondary: BuddyAvatar(name: buddy.name),
    title: Text(buddy.name, maxLines: 1, overflow: TextOverflow.ellipsis),
    subtitle: Text(l10n.diveCountShort(buddy.dives)),
  );
}
