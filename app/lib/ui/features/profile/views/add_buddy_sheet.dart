import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

/// Returns the name typed or picked from earlier dives, or null.
Future<String?> showAddBuddySheet(BuildContext context, {required List<String> suggestions}) => showModalBottomSheet<String>(
  context: context,
  isScrollControlled: true,
  builder: (context) => _AddBuddySheet(suggestions: suggestions),
);

class _AddBuddySheet extends StatefulWidget {
  const _AddBuddySheet({required this.suggestions});

  final List<String> suggestions;

  @override
  State<_AddBuddySheet> createState() => _AddBuddySheetState();
}

class _AddBuddySheetState extends State<_AddBuddySheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _controller.text.trim();
    if (name.isNotEmpty) Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 16 + MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              maxLength: 60,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(labelText: l10n.buddyNameLabel, counterText: ''),
              onSubmitted: (_) => _submit(),
            ),
            if (widget.suggestions.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                l10n.recentBuddiesLabel,
                style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                children: [
                  for (final name in widget.suggestions)
                    ActionChip(label: Text(name), onPressed: () => Navigator.of(context).pop(name)),
                ],
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _submit, child: Text(l10n.add))),
          ],
        ),
      ),
    );
  }
}
