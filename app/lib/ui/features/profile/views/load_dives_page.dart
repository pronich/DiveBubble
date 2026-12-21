import 'package:dive_computer/dive_computer.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../data/repositories/dive_computer_repository.dart';
import '../../../../domain/computer_dives.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/formatting/dive_gas_format.dart';
import '../view_models/load_dives_view_model.dart';
import '../view_models/profile_view_model.dart';
import 'loaded_dives_view.dart';

/// What the diver chose to do without Bluetooth.
enum LoadInstead { file, manual }

class LoadDivesPage extends StatefulWidget {
  const LoadDivesPage({super.key, required this.viewModel, required this.computers});

  final ProfileViewModel viewModel;
  final DiveComputerRepository computers;

  @override
  State<LoadDivesPage> createState() => _LoadDivesPageState();
}

class _LoadDivesPageState extends State<LoadDivesPage> {
  late final _load = LoadDivesViewModel(profile: widget.viewModel, computers: widget.computers);

  @override
  void initState() {
    super.initState();
    _load.search();
  }

  @override
  void dispose() {
    _load.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _load,
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      if (_load.step == LoadStep.saved) return LoadedDivesView(viewModel: widget.viewModel, ids: _load.addedIds);
      return Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: false,
          titleSpacing: 0,
          title: Text(
            _load.step == LoadStep.review || _load.step == LoadStep.choose ? _load.computer!.name : l10n.loadDivesTitle,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
          ),
        ),
        body: switch (_load.step) {
          LoadStep.search => _Search(load: _load, onInstead: _instead, onTellComputer: _tellComputer),
          LoadStep.help => _Help(load: _load, onInstead: _instead),
          LoadStep.reading => _Reading(load: _load),
          LoadStep.choose => _Choose(load: _load),
          _ => _Review(load: _load, profile: widget.viewModel),
        },
        bottomNavigationBar: _button(l10n),
      );
    },
  );

  void _instead(LoadInstead choice) => Navigator.of(context).pop(choice);

  /// Collects which computers divers have, to choose what to read over Bluetooth next.
  Future<void> _tellComputer() async {
    final l10n = AppLocalizations.of(context);
    final model = await showDialog<String>(context: context, builder: (_) => const _TellComputerDialog());
    if (model == null || model.isEmpty || !mounted) return;
    final sent = await widget.viewModel.requestComputer(model);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(sent ? l10n.tellComputerThanks : l10n.couldNotSave)));
  }

  Widget? _button(AppLocalizations l10n) {
    final chosen = _load.chosen.length;
    final (label, onPressed) = switch (_load.step) {
      LoadStep.help => (l10n.searchAgainAction, _load.search),
      LoadStep.choose => (l10n.loadPickedCount(_load.picked.length), _load.picked.isEmpty ? null : _load.readPicked),
      LoadStep.review when _load.dives.isEmpty => (l10n.done, () => Navigator.of(context).pop()),
      LoadStep.review => (l10n.saveCount(chosen), chosen == 0 || _load.isSaving ? null : _load.save),
      _ => (null, null),
    };
    return label == null ? null : BottomButton(label: label, onPressed: onPressed);
  }
}

class _Search extends StatelessWidget {
  const _Search({required this.load, required this.onInstead, required this.onTellComputer});

  final LoadDivesViewModel load;
  final void Function(LoadInstead) onInstead;
  final VoidCallback onTellComputer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _Spread(
      top: [
        const SizedBox(height: 32),
        _Centered(
          icon: Icons.bluetooth,
          isBusy: load.found.isEmpty,
          title: l10n.searchingComputerTitle,
          body: l10n.searchingComputerBody,
        ),
        if (load.found.isNotEmpty) ...[
          const SizedBox(height: 28),
          _Card(
            title: l10n.foundNearbyLabel,
            children: [
              for (final c in load.found)
                _Line(
                  icon: Icons.watch_outlined,
                  title: c.name,
                  body: switch (load.lastLoads[c.deviceId]) {
                    final at? => l10n.lastLoadedOn(formatDiveDate(at, l10n.localeName)),
                    null => l10n.tapToLoad,
                  },
                  onTap: () => load.read(c),
                ),
            ],
          ),
        ],
      ],
      bottom: [
        _Card(
          children: [
            _Line(
              icon: Icons.insert_drive_file_outlined,
              title: l10n.importFileAction,
              body: l10n.importFormatsSubtitle,
              onTap: () => onInstead(LoadInstead.file),
            ),
            _Line(
              icon: Icons.watch_outlined,
              title: l10n.anotherComputerTitle,
              body: l10n.anotherComputerBody,
              onTap: onTellComputer,
            ),
            _Line(
              icon: Icons.help_outline,
              title: l10n.computerNotFoundAction,
              body: l10n.whatToCheck,
              onTap: load.showHelp,
            ),
          ],
        ),
      ],
    );
  }
}

class _Reading extends StatelessWidget {
  const _Reading({required this.load});

  final LoadDivesViewModel load;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return _Spread(
      top: [
        const SizedBox(height: 32),
        _Centered(
          icon: Icons.watch_outlined,
          isBusy: true,
          progress: load.progress,
          title: load.isConnected ? l10n.readingDivesTitle : l10n.connectingTo(load.computer!.name),
          body: l10n.keepComputerNear,
        ),
        if (load.isConnected) ...[
          const SizedBox(height: 24),
          if (load.readCount > 0)
            Text(l10n.divesReadCount(load.readCount), textAlign: TextAlign.center, style: theme.textTheme.titleMedium),
          if (load.isFirstLoad) ...[
            const SizedBox(height: 6),
            Text(
              l10n.firstLoadHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ],
      ],
      bottom: [
        SizedBox(
          height: 52,
          child: OutlinedButton(onPressed: load.stopReading, child: Text(l10n.stopReadingAction)),
        ),
      ],
    );
  }
}

class _Help extends StatelessWidget {
  const _Help({required this.load, required this.onInstead});

  final LoadDivesViewModel load;
  final void Function(LoadInstead) onInstead;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tips = [
      (l10n.tipTurnOnTitle, l10n.tipTurnOnBody),
      (l10n.tipCloseAppsTitle, l10n.tipCloseAppsBody),
      (l10n.tipAllowTitle, l10n.tipAllowBody),
    ];
    final phoneSettings = load.problem == LoadProblem.notAllowed || load.problem == LoadProblem.bluetoothOff;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(switch (load.problem) {
          LoadProblem.notFound => l10n.cantSeeComputerTitle,
          LoadProblem.couldNotConnect => l10n.couldNotConnectComputerTitle,
          LoadProblem.connectionLost => l10n.computerConnectionLostTitle,
          LoadProblem.bluetoothOff => l10n.bluetoothOffTitle,
          LoadProblem.notAllowed => l10n.bluetoothNotAllowedTitle,
          LoadProblem.notSupported => l10n.bluetoothNotSupportedTitle,
        }, style: _titleStyle(theme)),
        if (load.problem != LoadProblem.notSupported) ...[
          const SizedBox(height: 4),
          Text(phoneSettings ? l10n.tipAllowBody : l10n.oneOfThreeHelps, style: _bodyStyle(theme)),
          const SizedBox(height: 16),
          if (load.problem == LoadProblem.notAllowed)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton(onPressed: Geolocator.openAppSettings, child: Text(l10n.openSettingsAction)),
            )
          else if (!phoneSettings)
            _Card(
              children: [for (final (i, (title, body)) in tips.indexed) _Line(number: i + 1, title: title, body: body)],
            ),
        ],
        const SizedBox(height: 22),
        Text(l10n.stillStuckTitle, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17)),
        const SizedBox(height: 10),
        _Card(
          children: [
            _Line(
              icon: Icons.insert_drive_file_outlined,
              title: l10n.importFileAction,
              body: l10n.fromComputersAppBody,
              onTap: () => onInstead(LoadInstead.file),
            ),
            _Line(
              icon: Icons.edit_outlined,
              title: l10n.recordByHandAction,
              body: l10n.computerDataLaterBody,
              onTap: () => onInstead(LoadInstead.manual),
            ),
          ],
        ),
      ],
    );
  }
}

class _Review extends StatelessWidget {
  const _Review({required this.load, required this.profile});

  final LoadDivesViewModel load;
  final ProfileViewModel profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final fresh = [
      for (final d in load.dives)
        if (d.existingId == null) d,
    ];
    final toComplete = [
      for (final d in load.dives)
        if (d.existingId != null && !d.refresh) d,
    ];
    final notice = switch (load.end) {
      ReadingEnd.stopped => l10n.readingStoppedNotice,
      ReadingEnd.interrupted => l10n.connectionLostNotice,
      _ when load.dives.isEmpty => l10n.allDivesInLog,
      _ => load.hasKnownDives ? l10n.restAlreadyInLog : null,
    };

    final rows = <Widget>[];
    DateTime? day;
    for (final d in fresh) {
      final start = d.dive.start;
      final date = DateTime(start.year, start.month, start.day);
      if (date != day) rows.add(_GroupLabel(formatDiveDate(date, l10n.localeName)));
      day = date;
      rows.add(_DiveChoice(load: load, dive: d));
    }
    if (toComplete.isNotEmpty) {
      rows.add(_GroupLabel(l10n.inLogWithoutChart));
      for (final d in toComplete) {
        final index = profile.diveLog.indexWhere((e) => e.id == d.existingId);
        rows.add(
          _DiveChoice(
            load: load,
            dive: d,
            existing: index < 0 ? null : profile.diveLog[index],
            existingNumber: index < 0 ? null : profile.diveNumberAt(index),
          ),
        );
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Text(l10n.completeDiveNote, style: _bodyStyle(theme)),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            fresh.isEmpty && toComplete.isNotEmpty
                ? l10n.divesToCompleteCount(toComplete.length)
                : l10n.newDivesCount(fresh.length),
            style: _titleStyle(theme),
          ),
        ),
        if (notice != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Text(notice, style: _bodyStyle(theme)),
          ),
        ...rows,
      ],
    );
  }
}

/// The computer's list before reading: the diver ticks what to load.
class _Choose extends StatelessWidget {
  const _Choose({required this.load});

  final LoadDivesViewModel load;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final selectable = load.listed.length - load.inLog.length;
    final rows = <Widget>[];
    DateTime? day;
    for (final d in load.listed) {
      final date = DateTime(d.start.year, d.start.month, d.start.day);
      if (date != day) rows.add(_GroupLabel(formatDiveDate(date, l10n.localeName)));
      day = date;
      final logged = load.inLog.contains(d.id);
      final seconds = d.seconds;
      rows.add(
        Material(
          color: scheme.surface,
          child: InkWell(
            onTap: logged ? null : () => load.togglePick(d.id),
            child: Container(
              padding: const EdgeInsets.fromLTRB(6, 6, 16, 6),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: logged || load.picked.contains(d.id),
                    onChanged: logged ? null : (_) => load.togglePick(d.id),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      TimeOfDay.fromDateTime(d.start).format(context),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                        color: logged ? scheme.onSurfaceVariant : null,
                      ),
                    ),
                  ),
                  Text(
                    logged
                        ? l10n.inLogLabel
                        : load.outdated.contains(d.id)
                        ? l10n.updateChartLabel
                        : (seconds == null ? '' : l10n.minutesShort((seconds / 60).round())),
                    style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(l10n.chooseDivesToLoadTitle, style: _titleStyle(theme)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Text(selectable == 0 ? l10n.allDivesInLog : l10n.chooseDivesToLoadBody, style: _bodyStyle(theme)),
        ),
        if (selectable > 1)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: load.toggleAll,
                child: Text(load.picked.length == selectable ? l10n.pickNoneAction : l10n.pickAllAction),
              ),
            ),
          ),
        ...rows,
      ],
    );
  }
}

class _DiveChoice extends StatelessWidget {
  const _DiveChoice({required this.load, required this.dive, this.existing, this.existingNumber});

  final LoadDivesViewModel load;
  final NewComputerDive dive;
  final DiveLogEntry? existing;
  final int? existingNumber;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final d = dive.dive;
    final time = TimeOfDay.fromDateTime(d.start).format(context);
    final gas = d.gases.firstOrNull;
    final details = [
      l10n.minutesShort(d.seconds ~/ 60),
      if (d.minTemperature != null) '${d.minTemperature!.round()}°C',
      if (existing == null && gas != null) formatGas(DiveGas(o2: gas.o2, he: gas.he), l10n),
      if (existing?.siteName != null) existing!.siteName!,
    ].join(' · ');

    return Material(
      color: scheme.surface,
      child: InkWell(
        onTap: () => load.toggle(dive),
        child: Container(
          padding: const EdgeInsets.fromLTRB(6, 10, 16, 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
          ),
          child: Row(
            children: [
              Checkbox(value: !load.skipped.contains(dive), onChanged: (_) => load.toggle(dive)),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      existing == null ? time : '${formatDiveDate(d.start, l10n.localeName)}, $time',
                      style: theme.textTheme.titleSmall?.copyWith(fontSize: 15),
                    ),
                    Text(
                      details,
                      style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: scheme.onSurfaceVariant),
                    ),
                    if (existingNumber != null)
                      Text(
                        l10n.completesYourDive(existingNumber!),
                        style: theme.textTheme.labelLarge?.copyWith(fontSize: 13, color: scheme.primary),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.depthExactMeters(d.maxDepth.round()),
                style: theme.textTheme.titleMedium?.copyWith(fontSize: 17),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

TextStyle? _titleStyle(ThemeData theme) =>
    theme.textTheme.titleLarge?.copyWith(fontSize: 24, fontWeight: FontWeight.w700);

TextStyle? _bodyStyle(ThemeData theme) =>
    theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
    child: Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.labelLarge?.copyWith(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  );
}

/// Content from the top and choices at the bottom; scrolls when both don't fit.
class _Spread extends StatelessWidget {
  const _Spread({required this.top, required this.bottom});

  final List<Widget> top;
  final List<Widget> bottom;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [...top, const SizedBox(height: 24), const Spacer(), ...bottom],
          ),
        ),
      ),
    ],
  );
}

class _Centered extends StatelessWidget {
  const _Centered({required this.icon, required this.title, required this.body, this.isBusy = false, this.progress});

  final IconData icon;
  final String title;
  final String body;
  final bool isBusy;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fab = theme.floatingActionButtonTheme;
    return Column(
      children: [
        SizedBox.square(
          dimension: 132,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, shape: BoxShape.circle),
              ),
              if (isBusy)
                SizedBox.square(
                  dimension: 108,
                  child: CircularProgressIndicator(value: progress, strokeWidth: 4, strokeCap: StrokeCap.round),
                ),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(color: fab.backgroundColor, shape: BoxShape.circle),
                child: Icon(icon, size: 38, color: fab.foregroundColor),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(body, textAlign: TextAlign.center, style: _bodyStyle(theme)),
        ),
      ],
    );
  }
}

class _TellComputerDialog extends StatefulWidget {
  const _TellComputerDialog();

  @override
  State<_TellComputerDialog> createState() => _TellComputerDialogState();
}

class _TellComputerDialogState extends State<_TellComputerDialog> {
  final _field = TextEditingController();

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void send() => Navigator.of(context).pop(_field.text.trim());
    return AlertDialog(
      title: Text(l10n.tellComputerTitle),
      content: TextField(
        controller: _field,
        autofocus: true,
        maxLength: 100,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.send,
        onSubmitted: (_) => send(),
        decoration: InputDecoration(hintText: l10n.tellComputerHint, counterText: ''),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
        TextButton(onPressed: send, child: Text(l10n.sendAction)),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({this.title, required this.children});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Text(
                title!,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 13, color: scheme.onSurfaceVariant),
              ),
            ),
          for (final (i, child) in children.indexed) ...[
            if (i > 0 || title != null) Divider(height: 1, color: scheme.outlineVariant),
            child,
          ],
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({this.icon, this.number, required this.title, required this.body, this.onTap});

  final IconData? icon;
  final int? number;
  final String title;
  final String body;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          spacing: 14,
          children: [
            if (icon != null) Icon(icon, color: scheme.primary),
            if (number != null)
              CircleAvatar(
                radius: 16,
                backgroundColor: scheme.primaryContainer,
                child: Text('$number', style: theme.textTheme.titleSmall?.copyWith(color: scheme.onPrimaryContainer)),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(title, style: theme.textTheme.titleSmall?.copyWith(fontSize: 15)),
                  Text(body, style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: scheme.onSurfaceVariant)),
                ],
              ),
            ),
            if (onTap != null) Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

/// The page's main button, fixed at the bottom.
class BottomButton extends StatelessWidget {
  const BottomButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SafeArea(
    minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    child: SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(onPressed: onPressed, child: Text(label)),
    ),
  );
}
