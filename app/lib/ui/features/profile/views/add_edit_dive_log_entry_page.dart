import 'dart:async';

import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../domain/dive_suggestions.dart';
import '../../../../domain/entities/dive_buddies.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/widgets/hide_keyboard_button.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/formatting/dive_gas_format.dart';
import '../../../core/widgets/calendar_picker_sheet.dart';
import '../../../core/widgets/pick_image.dart';
import '../view_models/profile_view_model.dart';
import 'buddy_picker_sheet.dart';
import 'buddy_chip.dart';
import 'dive_photo.dart';

const _air = DiveGas(o2: 21);
const _commonGases = [_air, DiveGas(o2: 32), DiveGas(o2: 36)];
const _otherGases = [DiveGas(o2: 28), DiveGas(o2: 30), DiveGas(o2: 34), DiveGas(o2: 40)];

// Menu entries that open the mix dialog.
const _nitrox = 'nitrox', _trimix = 'trimix';

/// For an imported entry, the measured fields came from the diver's dive computer and are read-only.
class AddEditDiveLogEntryPage extends StatefulWidget {
  const AddEditDiveLogEntryPage({super.key, required this.viewModel, this.existing});

  final ProfileViewModel viewModel;
  final DiveLogEntry? existing;

  bool get isEdit => existing != null;
  bool get measuredFieldsLocked => existing?.isImported ?? false;

  @override
  State<AddEditDiveLogEntryPage> createState() => _AddEditDiveLogEntryPageState();
}

class _AddEditDiveLogEntryPageState extends State<AddEditDiveLogEntryPage> {
  late DateTime _date;
  late TimeOfDay _time;
  final _depth = TextEditingController();
  final _duration = TextEditingController();
  final _temperature = TextEditingController();
  final _country = TextEditingController();
  final _site = TextEditingController();
  final _notes = TextEditingController();
  final _siteFocus = FocusNode();
  final _countryFocus = FocusNode();
  List<String> _sharedCountries = const [];
  List<String> _sharedSites = const [];
  String _sharedSitesFor = '';
  Timer? _sitesLater;
  late List<DiveGas> _gases = widget.existing?.gases ?? const [_air];
  late List<DiveBuddy> _buddies = widget.existing?.buddies ?? const [];
  String? _newPhotoPath;
  bool _photoRemoved = false;
  bool _showErrors = false;
  bool _filled = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final time = widget.existing?.localTime ?? DateTime.now();
    _date = DateTime(time.year, time.month, time.day);
    _time = TimeOfDay.fromDateTime(time);
    _site.addListener(() => setState(() {}));
    _siteFocus.addListener(() => setState(() {}));
    _countryFocus.addListener(() => setState(() {}));
    _country.addListener(_countryChanged);
    widget.viewModel.divePlaces().then((names) {
      if (mounted) setState(() => _sharedCountries = names);
    });
  }

  // Sites other divers logged follow the country being typed, fetched once it settles.
  void _countryChanged() {
    setState(() {});
    _sitesLater?.cancel();
    final country = _country.text.trim();
    if (country.toLowerCase() == _sharedSitesFor.toLowerCase()) return;
    _sitesLater = Timer(const Duration(milliseconds: 400), () async {
      final names = country.isEmpty ? const <String>[] : await widget.viewModel.divePlaces(country: country);
      if (mounted && _country.text.trim() == country) {
        setState(() {
          _sharedSites = names;
          _sharedSitesFor = country;
        });
      }
    });
  }

  // Not initState: the numbers are written with the app language's own decimal separator.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final e = widget.existing;
    if (_filled || e == null) return;
    _filled = true;
    final locale = AppLocalizations.of(context).localeName;
    String number(num? v) => v == null ? '' : formatDecimal(v.toDouble(), locale);
    _depth.text = number(e.maxDepthM);
    _duration.text = number(e.durationMinutes);
    _temperature.text = number(e.minTemperatureC);
    _country.text = e.country ?? '';
    _site.text = e.siteName ?? '';
    _notes.text = e.notes ?? '';
  }

  @override
  void dispose() {
    for (final c in [_depth, _duration, _temperature, _country, _site, _notes]) {
      c.dispose();
    }
    _siteFocus.dispose();
    _countryFocus.dispose();
    _sitesLater?.cancel();
    super.dispose();
  }

  DateTime get _wall => DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locked = widget.measuredFieldsLocked;
    const gap = SizedBox(height: 18);

    return Theme(
      data: _formTheme(theme),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: false,
          titleSpacing: 0,
          title: Text(
            widget.isEdit ? l10n.editDiveTitle : l10n.newDiveTitle(widget.viewModel.numberForNewDive(_wall)),
            style: theme.textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          actions: [
            if (widget.isEdit)
              IconButton(icon: const Icon(Icons.delete_outline), tooltip: l10n.delete, onPressed: _confirmDelete),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            if (locked) ...[
              Text(
                l10n.computerDataLockedNotice,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 13,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              gap,
            ] else ...[
              _Pair(
                _Field(l10n.dateLabel, _PickerBox(formatDiveDate(_date, l10n.localeName), onTap: _pickDate)),
                _Field(l10n.startTimeLabel, _PickerBox(_time.format(context), onTap: _pickTime)),
              ),
              gap,
            ],
            _Field(
              l10n.countryLabel,
              TextField(
                controller: _country,
                focusNode: _countryFocus,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
              ),
            ),
            ..._countrySuggestions(theme),
            gap,
            _Field(
              l10n.siteLabel,
              TextField(controller: _site, focusNode: _siteFocus, textCapitalization: TextCapitalization.words),
            ),
            ..._siteSuggestions(l10n, theme),
            gap,
            if (!locked) ...[
              _Pair(
                _Field(l10n.depthMetersLabel, _numberField(_depth, decimal: true)),
                _Field(l10n.diveTimeMinutesLabel, _numberField(_duration)),
                _Field(l10n.minTempFieldLabel, _numberField(_temperature, decimal: true, signed: true)),
              ),
              gap,
            ],
            // With several gases the computer knew the order of switching; one button can't edit that.
            if (_gases.length <= 1) ...[_Field(l10n.gasLabel, _gasButtons(l10n)), gap],
            _photoAndBuddies(l10n),
            gap,
            _Field(
              l10n.notesLabel,
              TextField(
                controller: _notes,
                textCapitalization: TextCapitalization.sentences,
                minLines: 3,
                maxLines: 8,
              ),
            ),
          ],
        ),
        floatingActionButton: const HideKeyboardButton(),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
                ),
              ListenableBuilder(
                listenable: widget.viewModel,
                builder: (context, _) => SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: widget.viewModel.isSubmittingDiveLog ? null : _save,
                    child: Text(l10n.save),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// White boxes with a thin border, so fields stand out on the page without the grey fill used elsewhere.
  ThemeData _formTheme(ThemeData theme) {
    OutlineInputBorder border(Color color, [double width = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );
    final scheme = theme.colorScheme;
    return theme.copyWith(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        isDense: true,
        border: border(scheme.outline),
        enabledBorder: border(scheme.outline),
        focusedBorder: border(scheme.primary, 1.5),
        errorBorder: border(scheme.error, 1.5),
        focusedErrorBorder: border(scheme.error, 1.5),
        errorMaxLines: 2,
      ),
    );
  }

  Widget _numberField(TextEditingController controller, {bool decimal = false, bool signed = false}) =>
      ValueListenableBuilder(
        valueListenable: controller,
        builder: (context, _, _) => TextField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(decimal: decimal, signed: signed),
          decoration: InputDecoration(
            errorText: _showErrors && !_isValid(controller) ? AppLocalizations.of(context).checkNumberError : null,
          ),
        ),
      );

  bool _isValid(TextEditingController c) {
    if (c.text.trim().isEmpty) return true;
    final value = _number(c);
    if (value == null) return false;
    return c == _temperature ? value > -5 && value < 50 : value > 0 && value < (c == _depth ? 350 : 1500);
  }

  List<Widget> _countrySuggestions(ThemeData theme) {
    if (!_countryFocus.hasFocus) return const [];
    final countries = suggestCountries(widget.viewModel.diveLog, _country.text, shared: _sharedCountries);
    final typed = _country.text.trim().toLowerCase();
    if (countries.isEmpty || (countries.length == 1 && countries.first.toLowerCase() == typed)) return const [];
    final scheme = theme.colorScheme;
    return [
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final c in countries)
            ActionChip(
              avatar: Icon(Icons.public, size: 18, color: scheme.primary),
              label: Text(c),
              onPressed: () {
                _country.text = c;
                _siteFocus.requestFocus();
              },
            ),
        ],
      ),
    ];
  }

  List<Widget> _siteSuggestions(AppLocalizations l10n, ThemeData theme) {
    // Offered for an empty site and while typing one; a finished form shouldn't push its own fields down.
    if (!_siteFocus.hasFocus && (_site.text.isNotEmpty || widget.isEdit)) return const [];
    final country = _country.text.trim();
    final shared = country.toLowerCase() == _sharedSitesFor.toLowerCase() ? _sharedSites : const <String>[];
    final sites = suggestSites(
      widget.viewModel.diveLog,
      _site.text,
      country: country,
      shared: shared,
      limit: country.isEmpty ? 3 : 5,
    );
    final typed = _site.text.trim().toLowerCase();
    if (sites.isEmpty || (sites.length == 1 && sites.first.name.toLowerCase() == typed)) return const [];
    final scheme = theme.colorScheme;
    final secondary = theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: scheme.onSurfaceVariant);
    return [
      const SizedBox(height: 12),
      Text(country.isEmpty ? l10n.recentSitesLabel : l10n.sitesInCountryLabel(country), style: secondary),
      const SizedBox(height: 6),
      Material(
        color: scheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: scheme.outline),
        ),
        child: Column(
          children: [
            for (final (i, site) in sites.indexed) ...[
              if (i > 0) Divider(height: 1, color: scheme.outlineVariant),
              InkWell(
                onTap: () {
                  _site.text = site.name;
                  if (site.country != null) _country.text = site.country!;
                  _siteFocus.unfocus();
                },
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 50),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        Icon(Icons.place_outlined, size: 20, color: scheme.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(site.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall),
                        ),
                        if (site.country != null) ...[const SizedBox(width: 10), Text(site.country!, style: secondary)],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ];
  }

  Widget _gasButtons(AppLocalizations l10n) {
    // No gas on an imported dive reads as air everywhere, so it shows as air here too.
    final current = _gases.isEmpty || _gases.first.isAir ? _air : _gases.first;
    final isOther = !_commonGases.contains(current);
    return Row(
      spacing: 8,
      children: [
        for (final gas in _commonGases)
          Expanded(
            child: _ChoiceButton(
              label: formatGas(gas, l10n),
              selected: gas == current,
              onTap: () => setState(() => _gases = [gas]),
            ),
          ),
        Expanded(
          child: PopupMenuButton<Object>(
            tooltip: l10n.gasOther,
            onSelected: (choice) async {
              final gas = choice is DiveGas
                  ? choice
                  : await showDialog<DiveGas>(
                      context: context,
                      builder: (_) => _GasDialog(trimix: choice == _trimix, initial: current),
                    );
              if (gas != null && mounted) setState(() => _gases = [gas]);
            },
            itemBuilder: (_) => [
              for (final gas in _otherGases) PopupMenuItem(value: gas, child: Text(formatGas(gas, l10n))),
              const PopupMenuDivider(),
              PopupMenuItem(value: _nitrox, child: Text(l10n.otherNitroxAction)),
              PopupMenuItem(value: _trimix, child: Text(l10n.trimixAction)),
            ],
            child: _ChoiceButton(
              label: isOther ? formatGas(current, l10n) : l10n.gasOther,
              selected: isOther,
              hasMenu: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _photoAndBuddies(AppLocalizations l10n) {
    final hasPhoto = _newPhotoPath != null || (!_photoRemoved && (widget.existing?.hasPhoto ?? false));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasPhoto) ...[_photoPreview(l10n), const SizedBox(height: 12)],
        if (_buddies.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final buddy in _buddies)
                BuddyChip(
                  name: buddy.name,
                  avatarUrl: _accountOf(buddy)?.avatarUrl,
                  onRemove: () => setState(() => _buddies = [..._buddies]..remove(buddy)),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Row(
          spacing: 12,
          children: [
            if (!hasPhoto)
              Expanded(child: _AddButton(icon: Icons.photo_camera_outlined, label: l10n.addPhotoAction, onTap: _pickPhoto)),
            Expanded(child: _AddButton(icon: Icons.person_outline, label: l10n.addBuddyAction, onTap: _addBuddy)),
          ],
        ),
      ],
    );
  }

  Widget _photoPreview(AppLocalizations l10n) => SizedBox(
    height: 180,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (_newPhotoPath != null)
            Image.file(File(_newPhotoPath!), fit: BoxFit.cover, cacheWidth: 1200)
          else
            DivePhoto(entry: widget.existing!),
          Positioned(
            top: 8,
            right: 8,
            child: Row(
              spacing: 8,
              children: [
                IconButton.filled(icon: const Icon(Icons.photo_camera_outlined), tooltip: l10n.changePhoto, onPressed: _pickPhoto),
                IconButton.filled(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l10n.removePhoto,
                  onPressed: () => setState(() {
                    _newPhotoPath = null;
                    _photoRemoved = true;
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Future<void> _pickPhoto() async {
    final path = await pickImage(context);
    if (path != null && mounted) {
      setState(() {
        _newPhotoPath = path;
        _photoRemoved = false;
      });
    }
  }

  Future<void> _addBuddy() async {
    FocusScope.of(context).unfocus();
    final existing = widget.existing;
    final picked = await showBuddyPicker(
      context,
      groups: groupBuddies(
        widget.viewModel.diveLog.where((e) => e.id != existing?.id).toList(),
        existing?.divedAt ?? _wall,
      ),
      selected: _buddies,
      // Those already on the dive by QR don't need it suggested.
      accounts: [
        for (final a in widget.viewModel.buddies?.buddies ?? const <BuddyAccount>[])
          if (!(existing?.groupMembers.any((m) => m.userId == a.userId) ?? false)) a,
      ],
    );
    if (picked != null && mounted) setState(() => _buddies = picked);
  }

  BuddyAccount? _accountOf(DiveBuddy b) =>
      widget.viewModel.buddies?.buddies.where((a) => a.userId == b.userId && b.userId != null).firstOrNull;

  Future<void> _pickDate() async {
    final picked = await showCalendarPicker(context, initialDate: _date, minimumDate: DateTime(_date.year - 20));
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null && mounted) setState(() => _time = picked);
  }

  // Accepts both separators: many phone keyboards only offer a comma.
  double? _number(TextEditingController c) => double.tryParse(c.text.trim().replaceAll(',', '.').replaceAll('−', '-'));

  String? _text(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    final existing = widget.existing;
    final locked = widget.measuredFieldsLocked;
    if (!locked && ![_depth, _duration, _temperature].every(_isValid)) {
      setState(() => _showErrors = true);
      return;
    }
    final draft = DiveDraft(
      divedAt: existing == null
          ? _wall
          : locked
          ? existing.divedAt
          : existing.instantFor(_wall),
      maxDepthM: locked ? existing!.maxDepthM : _number(_depth),
      durationMinutes: locked ? existing!.durationMinutes : _number(_duration)?.round(),
      minTemperatureC: locked ? existing!.minTemperatureC : _number(_temperature),
      country: _text(_country),
      siteName: _text(_site),
      notes: _text(_notes),
      gases: _gases,
      buddies: _buddies,
    );

    setState(() => _error = null);
    final error = existing == null
        ? await widget.viewModel.addDive(draft, photoPath: _newPhotoPath)
        : await widget.viewModel.updateDive(
            existing.id,
            draft,
            photoPath: _newPhotoPath,
            removePhoto: _photoRemoved && existing.hasPhoto,
          );
    if (!mounted) return;
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    Navigator.of(context).pop();
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteThisDiveTitle),
        content: Text(l10n.cantBeUndone),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final ok = await widget.viewModel.deleteDiveLogEntry(widget.existing!.id);
    if (!mounted) return;
    if (!ok) {
      setState(() => _error = widget.viewModel.error);
      return;
    }
    Navigator.of(context).pop();
  }
}

/// A small caption above the box, as in the mockup, instead of Material's floating label.
class _Field extends StatelessWidget {
  const _Field(this.label, this.child);

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelLarge?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 6),
        Semantics(label: label, child: child),
      ],
    );
  }
}

class _Pair extends StatelessWidget {
  const _Pair(this.first, this.second, [this.third]);

  final Widget first;
  final Widget second;
  final Widget? third;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 12,
    children: [for (final child in [first, second, ?third]) Expanded(child: child)],
  );
}

class _PickerBox extends StatelessWidget {
  const _PickerBox(this.text, {required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: onTap,
    child: InputDecorator(
      decoration: const InputDecoration(),
      child: Text(text, maxLines: 1, style: Theme.of(context).textTheme.bodyLarge),
    ),
  );
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({required this.label, required this.selected, this.onTap, this.hasMenu = false});

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool hasMenu;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fab = theme.floatingActionButtonTheme;
    final ink = selected ? fab.foregroundColor! : theme.colorScheme.onSurface;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: selected ? BorderSide.none : BorderSide(color: theme.colorScheme.outline),
    );
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? fab.backgroundColor : theme.colorScheme.surface,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Container(
            height: 46,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                children: [
                  Text(label, style: theme.textTheme.labelLarge?.copyWith(color: ink)),
                  if (hasMenu) Icon(Icons.expand_more, size: 18, color: ink),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(64),
      foregroundColor: Theme.of(context).colorScheme.primary,
      side: BorderSide(color: Theme.of(context).colorScheme.outline),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    icon: Icon(icon),
    label: Text(label),
    onPressed: onTap,
  );
}

/// Any mix by its percentages: nitrox asks for oxygen only, trimix for oxygen and helium.
class _GasDialog extends StatefulWidget {
  const _GasDialog({required this.trimix, required this.initial});

  final bool trimix;
  final DiveGas initial;

  @override
  State<_GasDialog> createState() => _GasDialogState();
}

class _GasDialogState extends State<_GasDialog> {
  late final _o2 = TextEditingController(text: widget.trimix && widget.initial.he == 0 ? '18' : '${widget.initial.o2}');
  late final _he = TextEditingController(text: widget.initial.he > 0 ? '${widget.initial.he}' : '45');

  @override
  void dispose() {
    _o2.dispose();
    _he.dispose();
    super.dispose();
  }

  DiveGas? get _gas {
    final o2 = int.tryParse(_o2.text.trim());
    final he = widget.trimix ? int.tryParse(_he.text.trim()) : 0;
    if (o2 == null || he == null) return null;
    final fits = widget.trimix ? o2 >= 5 && he >= 1 && o2 + he <= 100 : o2 >= 21 && o2 <= 100;
    return fits ? DiveGas(o2: o2, he: he) : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gas = _gas;
    Widget field(TextEditingController c, String label, {bool last = false}) => TextField(
      controller: c,
      autofocus: c == _o2,
      keyboardType: TextInputType.number,
      textInputAction: last ? TextInputAction.done : TextInputAction.next,
      onChanged: (_) => setState(() {}),
      onSubmitted: last && gas != null ? (_) => Navigator.of(context).pop(gas) : null,
      decoration: InputDecoration(labelText: label, suffixText: '%'),
    );
    return AlertDialog(
      title: Text(widget.trimix ? l10n.trimixTitle : l10n.nitroxTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          field(_o2, l10n.oxygenLabel, last: !widget.trimix),
          if (widget.trimix) field(_he, l10n.heliumLabel, last: true),
          Text(
            gas == null ? (widget.trimix ? l10n.trimixRule : l10n.nitroxRule) : formatGas(gas, l10n),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: gas == null ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
        TextButton(onPressed: gas == null ? null : () => Navigator.of(context).pop(gas), child: Text(l10n.done)),
      ],
    );
  }
}
