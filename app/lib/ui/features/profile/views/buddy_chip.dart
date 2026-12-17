import 'package:flutter/material.dart';

/// A buddy's name with their avatar.
class BuddyChip extends StatelessWidget {
  const BuddyChip({super.key, required this.name, this.onRemove});

  final String name;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: EdgeInsets.fromLTRB(4, 4, onRemove == null ? 14 : 0, 4),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(22)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          BuddyAvatar(name: name),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          if (onRemove != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
              onPressed: onRemove,
            ),
        ],
      ),
    );
  }
}

/// A coloured initial; the same name gets the same colour everywhere.
class BuddyAvatar extends StatelessWidget {
  const BuddyAvatar({super.key, required this.name});

  final String name;

  static const _colors = [Color(0xFF0B3D91), Color(0xFF1F7A63), Color(0xFF8A4B14), Color(0xFF6B3FA0), Color(0xFFA83246)];

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: 18,
    // Not hashCode: it isn't promised to stay the same between app launches.
    backgroundColor: _colors[name.toLowerCase().runes.fold(0, (sum, c) => sum + c) % _colors.length],
    child: Text(
      name.characters.first.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white),
    ),
  );
}
