import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/profile_view_model.dart';
import 'add_edit_dive_log_entry_page.dart';
import 'dive_log_detail_page.dart';
import 'edit_profile_page.dart';
import 'load_dives_page.dart';

// Shared by the Dive Log home and the full list, so both add, import and open dives the same way.

/// Loading starts with a computer over Bluetooth; a file is the way for everything else.
Future<void> openLoadDives(BuildContext context, ProfileViewModel viewModel) async {
  final computers = viewModel.diveComputers;
  if (kIsWeb || computers == null) return openImport(context, viewModel);
  final instead = await Navigator.of(context).push<LoadInstead>(
    MaterialPageRoute(builder: (_) => LoadDivesPage(viewModel: viewModel, computers: computers)),
  );
  if (!context.mounted) return;
  switch (instead) {
    case LoadInstead.file:
      await openImport(context, viewModel);
    case LoadInstead.manual:
      await openAddDive(context, viewModel);
    case null:
      if (viewModel.consumeJustLoggedFirstEntry()) _afterFirstDive(context, viewModel);
  }
}

Future<void> openImport(BuildContext context, ProfileViewModel viewModel) async {
  final l10n = AppLocalizations.of(context);
  if (!await viewModel.ensureAccount(l10n.signInToImportReason) || !context.mounted) return;
  final choice = await showModalBottomSheet<_ImportChoice>(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: Text(l10n.importADiveLogFile),
            subtitle: Text(l10n.importFormatsSubtitle),
            onTap: () => Navigator.of(context).pop(_ImportChoice.file),
          ),
          ListTile(
            leading: const Icon(Icons.watch_outlined),
            title: Text(l10n.garminImportTitle),
            onTap: () => Navigator.of(context).pop(_ImportChoice.garmin),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.csvColumnFormatTitle),
            onTap: () => Navigator.of(context).pop(_ImportChoice.csv),
          ),
        ],
      ),
    ),
  );
  if (choice == null || !context.mounted) return;
  switch (choice) {
    case _ImportChoice.file:
      await _pickAndImportFile(context, viewModel);
    case _ImportChoice.garmin:
      _showInfo(context, l10n.garminImportTitle, l10n.garminImportBody);
    case _ImportChoice.csv:
      _showCSVFormatInfo(context);
  }
}

enum _ImportChoice { file, garmin, csv }

void _showInfo(BuildContext context, String title, String body) {
  final l10n = AppLocalizations.of(context);
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.gotIt))],
    ),
  );
}

Future<void> openAddDive(BuildContext context, ProfileViewModel viewModel) async {
  await Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => AddEditDiveLogEntryPage(viewModel: viewModel)));
  if (context.mounted && viewModel.consumeJustLoggedFirstEntry()) {
    _afterFirstDive(context, viewModel);
  }
}

void openDive(
  BuildContext context,
  ProfileViewModel viewModel,
  DiveLogEntry entry,
) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => DiveLogDetailPage(
        viewModel: viewModel,
        entryId: entry.id,
      ),
    ),
  );
}

void _showCSVFormatInfo(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.csvColumnFormatTitle),
      content: Text(l10n.csvColumnFormatBody),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.gotIt)),
      ],
    ),
  );
}

/// Extensions of the dive log files the server can read; a ZIP is Garmin Connect's export.
const diveFileExtensions = ['uddf', 'xml', 'fit', 'zip', 'csv', 'sql', 'db', 'sqlite'];

bool isDiveFile(String path) => diveFileExtensions.contains(path.split('.').last.toLowerCase());

Future<void> _pickAndImportFile(BuildContext context, ProfileViewModel viewModel) async {
  final picked = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: diveFileExtensions);
  if (picked?.path == null || !context.mounted) return;
  await importDiveFile(context, viewModel, picked!.path!);
}

/// Uploads a dive log file and says how many dives it brought in.
Future<void> importDiveFile(BuildContext context, ProfileViewModel viewModel, String path) async {
  final result = await viewModel.importDiveLog(path);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);

  if (result == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          viewModel.importFailedOffline
              ? l10n.importNeedsConnection
              : l10n.couldNotImport(viewModel.error ?? l10n.unknownError),
        ),
      ),
    );
    return;
  }

  final imported = result.skipped > 0
      ? l10n.diveImportedWithSkipped(result.imported, result.skipped)
      : l10n.diveImportedSimple(result.imported);
  // A file imported again only updates dives already in the log.
  final message = result.imported == 0 && result.completed > 0
      ? l10n.diveImportUpdated(result.completed)
      : result.completed > 0
      ? '$imported. ${l10n.chartsAddedCount(result.completed)}'
      : imported;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

  if (viewModel.consumeJustLoggedFirstEntry()) {
    _showUpdateUnloggedCountPrompt(context, viewModel);
  }
}

void _afterFirstDive(BuildContext context, ProfileViewModel viewModel) =>
    viewModel.isGuest ? _showStoredOnPhone(context, viewModel) : _showUpdateUnloggedCountPrompt(context, viewModel);

/// Said once a guest has a log: without an account it lives and dies with this phone.
Future<void> _showStoredOnPhone(BuildContext context, ProfileViewModel viewModel) async {
  final l10n = AppLocalizations.of(context);
  final signIn = await showModalBottomSheet<bool>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.smartphone_outlined, size: 36, color: theme.colorScheme.primary),
              const SizedBox(height: 12),
              Text(l10n.savedOnThisPhoneTitle, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                l10n.savedOnThisPhoneBody,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.signIn)),
              const SizedBox(height: 4),
              TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.continueWithoutAccount)),
            ],
          ),
        ),
      );
    },
  );
  if (signIn == true) await viewModel.ensureAccount(l10n.signInToKeepReason);
}

void _showUpdateUnloggedCountPrompt(BuildContext context, ProfileViewModel viewModel) {
  final l10n = AppLocalizations.of(context);
  final profile = viewModel.profile;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(l10n.updateUnloggedCountPromptBody),
      action: profile == null
          ? null
          : SnackBarAction(
              label: l10n.editProfileAction,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => EditProfilePage(viewModel: viewModel, profile: profile),
                ),
              ),
            ),
      duration: const Duration(seconds: 6),
    ),
  );
}
