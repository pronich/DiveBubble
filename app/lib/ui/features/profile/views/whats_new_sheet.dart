import 'package:flutter/material.dart';

import '../../../../domain/whats_new.dart';
import '../../../../l10n/app_localizations.dart';

enum WhatsNewAction { load, import }

/// Shown once after an update; returns the step the diver chose to take now.
Future<WhatsNewAction?> showWhatsNew(BuildContext context, WhatsNew news) => showModalBottomSheet<WhatsNewAction>(
  context: context,
  isScrollControlled: true,
  builder: (context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    Widget step(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          Icon(icon, size: 22, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
        ],
      ),
    );
    final primary = news.loadAgain ? WhatsNewAction.load : WhatsNewAction.import;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.auto_graph, size: 36, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(l10n.whatsNewTitle, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(l10n.whatsNewBody, style: muted),
            if (news.loadAgain) step(Icons.bluetooth, l10n.whatsNewLoadAgain),
            if (news.importAgain) step(Icons.upload_file_outlined, l10n.whatsNewImportAgain),
            const SizedBox(height: 16),
            Text(l10n.whatsNewNoDuplicates, style: muted),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(primary),
              child: Text(news.loadAgain ? l10n.loadDivesTitle : l10n.importFileAction),
            ),
            const SizedBox(height: 4),
            TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.gotIt)),
          ],
        ),
      ),
    );
  },
);
