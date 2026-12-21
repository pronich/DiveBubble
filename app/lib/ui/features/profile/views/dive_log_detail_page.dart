import 'package:flutter/material.dart';

import '../../../../domain/dive_links.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/formatting/dive_gas_format.dart';
import '../../../core/widgets/pick_image.dart';
import '../view_models/profile_view_model.dart';
import '../../buddies/views/buddy_actions.dart';
import 'add_edit_dive_log_entry_page.dart';
import 'buddy_chip.dart';
import 'dive_photo.dart';
import 'share_dive_page.dart';
import 'dive_profile_chart.dart';

/// One dive, top to bottom: photo, where and when, up to six metrics, the chart, buddies, notes.
class DiveLogDetailPage extends StatelessWidget {
  const DiveLogDetailPage({super.key, required this.viewModel, required this.entryId});

  final ProfileViewModel viewModel;

  /// An id rather than the entry itself, so an edit shows up here straight away.
  final String entryId;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final index = viewModel.diveLog.indexWhere((e) => e.id == entryId);
        if (index < 0) return const Scaffold(); // deleted from the edit page; _edit closes this one
        final entry = viewModel.diveLog[index];
        final number = viewModel.diveNumberAt(index);
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () => viewModel.load(quietly: true),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                _DiveAppBar(
                  entry: entry,
                  header: _Header(entry: entry, number: number, onPhoto: entry.hasPhoto),
                  onShare: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ShareDivePage(viewModel: viewModel, entry: entry, number: number),
                    ),
                  ),
                  onAddPhoto: () => _addPhoto(context),
                  onEdit: () => _edit(context, entry),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    entry.hasPhoto ? 22 : 0,
                    16,
                    32 + MediaQuery.paddingOf(context).bottom,
                  ),
                  sliver: SliverList.list(children: _content(context, entry, number)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _content(BuildContext context, DiveLogEntry entry, int number) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final heading = theme.textTheme.titleSmall?.copyWith(fontSize: 15);
    const gap = SizedBox(height: 24);
    return [
      if (!entry.hasPhoto) ...[_Header(entry: entry, number: number, onPhoto: false), gap],
      if (entry.isPending) ...[_UploadState(error: entry.syncError), gap],
      _Metrics(entry: entry),
      if (entry.profileSamples.length >= 2) ...[
        gap,
        DiveProfileChart(samples: entry.profileSamples, maxDepthM: entry.maxDepthM, gases: entry.gases),
      ],
      gap,
      _Buddies(viewModel: viewModel, entry: entry, heading: heading),
      if (entry.notes?.trim().isNotEmpty ?? false) ...[
        gap,
        Text(l10n.notesLabel, style: heading),
        const SizedBox(height: 6),
        Text(entry.notes!.trim(), style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.5)),
      ],
    ];
  }

  Future<void> _addPhoto(BuildContext context) async {
    final path = await pickImage(context);
    if (path == null) return;
    final error = await viewModel.setDivePhoto(entryId, path);
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Future<void> _edit(BuildContext context, DiveLogEntry entry) async {
    final navigator = Navigator.of(context);
    await navigator.push(
      MaterialPageRoute(
        builder: (_) => AddEditDiveLogEntryPage(viewModel: viewModel, existing: entry),
      ),
    );
    if (navigator.mounted && !viewModel.diveLog.any((e) => e.id == entryId)) navigator.pop();
  }
}

/// With a photo it opens as a 300 pt picture that folds into a plain bar; without one it is just the bar.
class _DiveAppBar extends StatelessWidget {
  const _DiveAppBar({
    required this.entry,
    required this.header,
    required this.onShare,
    required this.onAddPhoto,
    required this.onEdit,
  });

  final DiveLogEntry entry;
  final Widget header;
  final VoidCallback onShare;
  final VoidCallback onAddPhoto;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final photo = entry.hasPhoto;
    // White circles keep the icons readable on any picture.
    Widget onPicture(Widget child) => !photo
        ? child
        : Center(
            child: SizedBox.square(
              dimension: 44,
              child: Material(
                color: Colors.white,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: child,
              ),
            ),
          );

    final ink = photo ? const Color(0xFF0C1F3F) : null;
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: theme.scaffoldBackgroundColor,
      leadingWidth: photo ? 64 : null,
      leading: onPicture(BackButton(color: ink)),
      expandedHeight: photo ? 300 - MediaQuery.paddingOf(context).top : null,
      flexibleSpace: photo
          ? FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DivePhotoPage(entry: entry))),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    DivePhoto(entry: entry),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.3, 1],
                          colors: [Color(0x00061F4A), Color(0xE0061F4A)],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 18), child: header),
                    ),
                  ],
                ),
              ),
            )
          : null,
      actions: [
        if (!photo)
          IconButton(
            icon: const Icon(Icons.photo_camera_outlined),
            tooltip: l10n.addPhotoAction,
            onPressed: onAddPhoto,
          ),
        onPicture(
          IconButton(
            icon: Icon(Icons.ios_share, color: ink),
            tooltip: l10n.shareDiveTitle,
            onPressed: onShare,
          ),
        ),
        if (photo) const SizedBox(width: 8),
        onPicture(
          IconButton(
            icon: Icon(Icons.edit_outlined, color: ink),
            tooltip: l10n.editDiveTitle,
            onPressed: onEdit,
          ),
        ),
        SizedBox(width: photo ? 12 : 4),
      ],
    );
  }
}

class _UploadState extends StatelessWidget {
  const _UploadState({required this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final color = error == null ? theme.colorScheme.onSurfaceVariant : theme.colorScheme.error;
    return Row(
      spacing: 8,
      children: [
        Icon(error == null ? Icons.cloud_upload_outlined : Icons.cloud_off_outlined, size: 18, color: color),
        Expanded(
          child: Text(
            error == null ? l10n.waitingToUpload : l10n.diveNotUploaded(error!),
            style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: color),
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.entry, required this.number, required this.onPhoto});

  final DiveLogEntry entry;
  final int number;

  /// Over the photo's dark fade the text is always white.
  final bool onPhoto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final secondary = theme.textTheme.bodyMedium?.copyWith(
      color: onPhoto ? Colors.white : theme.colorScheme.onSurfaceVariant,
      fontSize: 15,
    );
    final numberText = l10n.diveNumberTitle(number);
    // The number is the title only when there is no place to name the dive by.
    final site = entry.siteName?.trim() ?? '';
    final country = entry.country?.trim() ?? '';
    final title = site.isNotEmpty ? site : country;
    final when =
        '${formatDiveDate(entry.localTime, l10n.localeName)}, '
        '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(entry.localTime), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Text(numberText, style: secondary?.copyWith(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
        ],
        Text(
          title.isNotEmpty ? title : numberText,
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 28,
            height: 1.2,
            fontWeight: FontWeight.w700,
            color: onPhoto ? Colors.white : null,
          ),
        ),
        const SizedBox(height: 4),
        Text(site.isNotEmpty && country.isNotEmpty ? '$country · $when' : when, style: secondary),
      ],
    );
  }
}

class _Metrics extends StatelessWidget {
  const _Metrics({required this.entry});

  final DiveLogEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String number(double v) => formatDecimal(v, l10n.localeName);
    // Anything the diver or the computer didn't give is left out rather than shown as a dash.
    final items = [
      if (entry.maxDepthM != null) (l10n.metersShort(number(entry.maxDepthM!)), l10n.maxDepthLabel),
      if (entry.avgDepthM != null) (l10n.metersShort(number(entry.avgDepthM!)), l10n.avgDepthShort),
      if (entry.durationMinutes != null) (l10n.minutesShort(entry.durationMinutes!), l10n.diveTimeLabel),
      if (entry.minTemperatureC != null) ('${number(entry.minTemperatureC!)}°C', l10n.minTempLabel),
      (_gasText(l10n), l10n.gasLabel),
      if (entry.hasDecoData) (_decoText(l10n), l10n.decoLabel),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 12.0;
        final width = (constraints.maxWidth - gap * 2) / 3;
        return Wrap(
          spacing: gap,
          runSpacing: 16,
          children: [for (final (value, label) in items) SizedBox(width: width, child: DiveMetric(value, label))],
        );
      },
    );
  }

  String _gasText(AppLocalizations l10n) {
    if (entry.gases.isEmpty) return l10n.gasAir;
    return entry.gases.map((g) => formatGas(g, l10n)).join(', ');
  }

  String _decoText(AppLocalizations l10n) {
    final stops = entry.decoStops;
    if (stops.isEmpty) return l10n.decoNone;
    // A long deco has a stop every 3 m, so past two only the range fits.
    if (stops.length > 2) return l10n.metersShort('${stops.first}–${stops.last}');
    return stops.map((s) => l10n.metersShort('$s')).join(', ');
  }
}

/// A big value with its label under it.
class DiveMetric extends StatelessWidget {
  const DiveMetric(this.value, this.label, {super.key});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            maxLines: 1,
            // Fraunces has no Cyrillic; the strut keeps values with a fallback font on the same line.
            strutStyle: const StrutStyle(fontSize: 22, height: 1.25, forceStrutHeight: true),
            style: theme.textTheme.headlineSmall?.copyWith(fontSize: 22),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// People on the dive: linked by QR first, then tagged and typed ones; the QR button links more.
class _Buddies extends StatelessWidget {
  const _Buddies({required this.viewModel, required this.entry, required this.heading});

  final ProfileViewModel viewModel;
  final DiveLogEntry entry;
  final TextStyle? heading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final linked = {for (final m in entry.groupMembers) m.userId};
    // A name typed before linking ("Mark") is the linked person ("Mark Holm"); show them once.
    final linkedNames = {
      for (final m in entry.groupMembers) ...{m.name.toLowerCase(), firstNameOf(m.name).toLowerCase()},
    };
    final chips = [
      for (final m in entry.groupMembers)
        BuddyChip(
          name: m.name,
          avatarUrl: m.avatarUrl,
          onTap: () => openBuddy(context, viewModel, userId: m.userId, name: m.name),
        ),
      for (final b in entry.buddies)
        if (b.userId == null) ...[
          if (!linkedNames.contains(b.name.toLowerCase())) BuddyChip(name: b.name),
        ] else if (!linked.contains(b.userId))
          BuddyChip(name: b.name, note: l10n.suggestedLabel),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.buddiesTitle, style: heading),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ...chips,
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44), shape: const StadiumBorder()),
              icon: const Icon(Icons.qr_code_2, size: 18),
              label: Text(l10n.qrAction),
              onPressed: () => openDiveQr(context, viewModel, entryId: entry.id),
            ),
          ],
        ),
        if (entry.groupMembers.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () => _leave(context),
              child: Text(l10n.leaveDiveAction),
            ),
          ),
      ],
    );
  }

  Future<void> _leave(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.leaveDiveAction),
        content: Text(l10n.leaveDiveConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.leave)),
        ],
      ),
    );
    if (ok == true) await viewModel.leaveDiveGroup(entry.id);
  }
}
