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
      if (viewModel.consumeJustLoggedFirstEntry()) _showUpdateUnloggedCountPrompt(context, viewModel);
  }
}

Future<void> openImport(BuildContext context, ProfileViewModel viewModel) async {
  final l10n = AppLocalizations.of(context);
  final pickFile = await showModalBottomSheet<bool>(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: Text(l10n.importADiveLogFile),
            subtitle: Text(l10n.importFormatsSubtitle),
            onTap: () => Navigator.of(context).pop(true),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.csvColumnFormatTitle),
            onTap: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    ),
  );
  if (pickFile == null || !context.mounted) return;
  if (pickFile) {
    await _pickAndImportFile(context, viewModel);
  } else {
    _showCSVFormatInfo(context);
  }
}

Future<void> openAddDive(BuildContext context, ProfileViewModel viewModel) async {
  await Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => AddEditDiveLogEntryPage(viewModel: viewModel)));
  if (context.mounted && viewModel.consumeJustLoggedFirstEntry()) {
    _showUpdateUnloggedCountPrompt(context, viewModel);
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

Future<void> _pickAndImportFile(BuildContext context, ProfileViewModel viewModel) async {
  final picked = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: ['uddf', 'xml', 'csv', 'sql', 'db', 'sqlite'],
  );
  if (picked?.path == null || !context.mounted) return;

  final result = await viewModel.importDiveLog(picked!.path!);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);

  if (result == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.couldNotImport(viewModel.error ?? l10n.unknownError))),
    );
    return;
  }

  final message = result.skipped > 0
      ? l10n.diveImportedWithSkipped(result.imported, result.skipped)
      : l10n.diveImportedSimple(result.imported);
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

  if (viewModel.consumeJustLoggedFirstEntry()) {
    _showUpdateUnloggedCountPrompt(context, viewModel);
  }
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
