import 'package:flutter/material.dart';

import '../../../../data/repositories/chat_repository.dart';
import '../../../../data/repositories/trip_repository.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../view_models/profile_view_model.dart';
import 'dive_log_actions.dart';
import 'dive_log_row.dart';

class DiveLogListPage extends StatefulWidget {
  const DiveLogListPage({
    super.key,
    required this.viewModel,
    required this.tripRepository,
    required this.chatRepository,
  });

  final ProfileViewModel viewModel;
  final TripRepository tripRepository;
  final ChatRepository chatRepository;

  @override
  State<DiveLogListPage> createState() => _DiveLogListPageState();
}

class _DiveLogListPageState extends State<DiveLogListPage> {
  bool _multiSelect = false;
  final Set<String> _selectedIds = {};

  void _enterMultiSelect(String id) {
    setState(() {
      _multiSelect = true;
      _selectedIds.add(id);
    });
  }

  void _toggleSelection(String id) {
    setState(() {
      if (!_selectedIds.remove(id)) _selectedIds.add(id);
      if (_selectedIds.isEmpty) _multiSelect = false;
    });
  }

  void _exitMultiSelect() {
    setState(() {
      _multiSelect = false;
      _selectedIds.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final entries = widget.viewModel.diveLog;
        return Scaffold(
          appBar: _multiSelect
              ? AppBar(
                  leading: IconButton(icon: const Icon(Icons.close), onPressed: _exitMultiSelect),
                  title: Text(l10n.selectedCountLabel(_selectedIds.length)),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: _selectedIds.isEmpty ? null : _confirmDeleteSelected,
                    ),
                  ],
                )
              : AppBar(
                  title: Text(l10n.allDivesTitle),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: Center(
                        child: Text(
                          '${entries.length}',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
          body: entries.isEmpty
              ? EmptyStateView(
                  icon: Icons.scuba_diving_outlined,
                  title: l10n.noDivesLoggedYet,
                  subtitle: l10n.addDiveOrImportBody,
                  ctaLabel: l10n.addADive,
                  onCtaPressed: () => openAddDive(context, widget.viewModel),
                )
              : ListView.builder(
                  // Room for the add button below the last row.
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: entries.length,
                  itemBuilder: (context, index) => _item(context, entries, index),
                ),
          floatingActionButton: _multiSelect
              ? null
              : FloatingActionButton(
                  tooltip: l10n.addADive,
                  onPressed: () => openAddDive(context, widget.viewModel),
                  child: const Icon(Icons.add),
                ),
        );
      },
    );
  }

  Widget _item(BuildContext context, List<DiveLogEntry> entries, int index) {
    final entry = entries[index];
    final date = entry.divedAt.toLocal();
    final previous = index == 0 ? null : entries[index - 1].divedAt.toLocal();
    final startsMonth = previous == null || previous.year != date.year || previous.month != date.month;
    final theme = Theme.of(context);

    Widget row = DiveLogRow(
      entry: entry,
      diveNumber: widget.viewModel.diveNumberAt(index),
      selected: _multiSelect ? _selectedIds.contains(entry.id) : null,
      onTap: () => _multiSelect
          ? _toggleSelection(entry.id)
          : openDive(context, widget.viewModel, entry, widget.tripRepository, widget.chatRepository),
      onLongPress: _multiSelect ? null : () => _enterMultiSelect(entry.id),
    );
    if (!_multiSelect) {
      row = Dismissible(
        key: ValueKey(entry.id),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) => _confirmDeleteOne(context, entry),
        background: Container(
          color: theme.colorScheme.errorContainer,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Icon(Icons.delete_outline, color: theme.colorScheme.onErrorContainer),
        ),
        child: row,
      );
    }

    return Column(
      key: ValueKey(entry.id),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (startsMonth)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              formatDiveMonth(entry.divedAt, AppLocalizations.of(context).localeName),
              style: theme.textTheme.labelLarge?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        row,
      ],
    );
  }

  Future<void> _confirmDeleteSelected() async {
    final l10n = AppLocalizations.of(context);
    final count = _selectedIds.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteDivesConfirmTitle(count)),
        content: Text(l10n.cantBeUndone),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final ids = _selectedIds.toList();
    final deleted = await widget.viewModel.deleteDiveLogEntries(ids);
    if (!mounted) return;
    _exitMultiSelect();
    if (deleted.length < ids.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.couldNotDeleteDivesError(ids.length - deleted.length, widget.viewModel.error ?? l10n.unknownError),
          ),
        ),
      );
    }
  }

  /// Confirms before deleting since a swipe is easy to trigger by accident.
  Future<bool> _confirmDeleteOne(BuildContext context, DiveLogEntry entry) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteThisDiveTitle),
        content: Text(l10n.cantBeUndone),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (confirmed != true) return false;
    final ok = await widget.viewModel.deleteDiveLogEntry(entry.id);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.couldNotDeleteWithError(widget.viewModel.error ?? l10n.unknownError))),
      );
    }
    return ok;
  }

}
