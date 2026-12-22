import 'package:flutter/material.dart';

import '../../../../domain/dive_suggestions.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/widgets/hide_keyboard_button.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/widgets/pick_image.dart';
import '../view_models/profile_view_model.dart';
import 'dive_photo.dart';
import 'load_dives_page.dart';

/// The dives are safe already; here their places and photos can be added, all optional.
class LoadedDivesView extends StatefulWidget {
  const LoadedDivesView({super.key, required this.viewModel, required this.ids});

  final ProfileViewModel viewModel;
  final List<String> ids;

  @override
  State<LoadedDivesView> createState() => _LoadedDivesViewState();
}

class _LoadedDivesViewState extends State<LoadedDivesView> {
  late final _sites = {for (final id in widget.ids) id: TextEditingController()};
  bool _isSaving = false;

  @override
  void dispose() {
    for (final c in _sites.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _done() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    String? error;
    // Read before the first write, so every dive can borrow the country of a place logged earlier.
    final log = widget.viewModel.diveLog;
    for (final MapEntry(key: id, value: controller) in _sites.entries) {
      final name = controller.text.trim();
      final dive = log.where((e) => e.id == id).firstOrNull;
      if (name.isEmpty || dive == null) continue;
      final known = suggestSites(log, name, limit: 20).where((s) => s.name.toLowerCase() == name.toLowerCase());
      final draft = DiveDraft.at(dive, siteName: name, country: known.firstOrNull?.country);
      error ??= await widget.viewModel.updateDive(id, draft);
    }
    if (!mounted) return;
    if (error == null) return Navigator.of(context).pop();
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
  }

  Future<void> _addPhoto(String id) async {
    final path = await pickImage(context);
    if (path == null || !mounted) return;
    final error = await widget.viewModel.setDivePhoto(id, path);
    if (error != null && mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Leaving with the back gesture must not lose the places already typed.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _done();
      },
      child: Scaffold(
        body: SafeArea(
          child: ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              final log = widget.viewModel.diveLog;
              final cards = [
                for (final (i, e) in log.indexed)
                  if (_sites.containsKey(e.id)) (entry: e, number: widget.viewModel.diveNumberAt(i)),
              ];
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                itemCount: cards.length + 1,
                itemBuilder: (context, i) => i > 0
                    ? Padding(padding: const EdgeInsets.only(top: 12), child: _card(l10n, theme, cards[i - 1].entry, cards[i - 1].number))
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: scheme.primaryContainer,
                            child: Icon(Icons.check, color: scheme.onPrimaryContainer),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            l10n.divesSavedTitle,
                            style: theme.textTheme.titleLarge?.copyWith(fontSize: 24, fontWeight: FontWeight.w700),
                          ),
                          if (cards.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              l10n.whereDidYouDive,
                              style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ],
                      ),
              );
            },
          ),
        ),
        floatingActionButton: const HideKeyboardButton(),
        bottomNavigationBar: BottomButton(label: l10n.done, onPressed: _isSaving ? null : _done),
      ),
    );
  }

  Widget _card(AppLocalizations l10n, ThemeData theme, DiveLogEntry entry, int number) {
    final scheme = theme.colorScheme;
    final secondary = theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: scheme.onSurfaceVariant);
    final controller = _sites[entry.id]!;
    final time = TimeOfDay.fromDateTime(entry.localTime).format(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: scheme.surface, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: scheme.primaryContainer,
                child: Text('$number', style: theme.textTheme.titleSmall?.copyWith(color: scheme.onPrimaryContainer)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${formatDiveDate(entry.localTime, l10n.localeName)}, $time',
                      style: theme.textTheme.titleSmall?.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if (entry.maxDepthM != null) l10n.depthExactMeters(entry.maxDepthM!.round()),
                        if (entry.durationMinutes != null) l10n.minutesShort(entry.durationMinutes!),
                      ].join(' · '),
                      style: secondary,
                    ),
                  ],
                ),
              ),
              Tooltip(
                message: entry.hasPhoto ? l10n.changePhoto : l10n.addPhotoAction,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _addPhoto(entry.id),
                  child: Container(
                    width: 52,
                    height: 52,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: scheme.outline),
                    ),
                    child: entry.hasPhoto
                        ? DivePhoto(entry: entry, decodeWidth: 160)
                        : Icon(Icons.photo_camera_outlined, color: scheme.primary),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(l10n.siteLabel, style: secondary),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              hintText: l10n.siteNameHint,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              fillColor: scheme.surface,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: scheme.outline),
              ),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, _, _) {
              final typed = controller.text.trim().toLowerCase();
              final sites = suggestSites(
                widget.viewModel.diveLog,
                typed,
                limit: 2,
              ).where((s) => s.name.toLowerCase() != typed).toList();
              if (sites.isEmpty) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final s in sites)
                      ActionChip(
                        label: Text(s.name),
                        onPressed: () => controller.value = TextEditingValue(
                          text: s.name,
                          selection: TextSelection.collapsed(offset: s.name.length),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
