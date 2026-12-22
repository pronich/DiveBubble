import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

/// A small button above the open keyboard that hides it; goes in Scaffold.floatingActionButton.
class HideKeyboardButton extends StatelessWidget {
  const HideKeyboardButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.viewInsetsOf(context).bottom == 0) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return SizedBox.square(
      dimension: 40,
      child: FloatingActionButton.small(
        heroTag: null,
        elevation: 1,
        backgroundColor: scheme.surfaceContainerHighest,
        foregroundColor: scheme.onSurfaceVariant,
        tooltip: AppLocalizations.of(context).hideKeyboard,
        onPressed: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: const Icon(Icons.keyboard_hide_outlined, size: 20),
      ),
    );
  }
}
