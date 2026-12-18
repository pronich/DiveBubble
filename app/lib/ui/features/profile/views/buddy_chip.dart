import 'package:flutter/material.dart';

/// A buddy's name with their avatar.
class BuddyChip extends StatelessWidget {
  const BuddyChip({super.key, required this.name, this.avatarUrl, this.note, this.onRemove, this.onTap});

  final String name;
  final String? avatarUrl;

  /// A word after the name, such as "Suggested".
  final String? note;
  final VoidCallback? onRemove;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chip = Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: EdgeInsets.fromLTRB(4, 4, onRemove == null ? 14 : 0, 4),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(22)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          BuddyAvatar(name: name, url: avatarUrl),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          if (note != null) ...[
            const SizedBox(width: 6),
            Text(note!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
          if (onRemove != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
              onPressed: onRemove,
            ),
        ],
      ),
    );
    if (onTap == null) return chip;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(borderRadius: BorderRadius.circular(22), onTap: onTap, child: chip),
    );
  }
}

/// A coloured initial, or the person's photo; the same name gets the same colour everywhere.
class BuddyAvatar extends StatelessWidget {
  const BuddyAvatar({super.key, required this.name, this.url, this.radius = 18});

  final String name;
  final String? url;
  final double radius;

  static const _colors = [Color(0xFF0B3D91), Color(0xFF1F7A63), Color(0xFF8A4B14), Color(0xFF6B3FA0), Color(0xFFA83246)];

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: radius,
    foregroundImage: url == null ? null : NetworkImage(url!),
    // Not hashCode: it isn't promised to stay the same between app launches.
    backgroundColor: _colors[name.toLowerCase().runes.fold(0, (sum, c) => sum + c) % _colors.length],
    child: Text(
      name.trim().isEmpty ? '?' : name.trim().characters.first.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white, fontSize: radius * 0.8),
    ),
  );
}
