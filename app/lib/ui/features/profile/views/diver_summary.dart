import 'package:flutter/material.dart';

import '../../../../domain/certification_level.dart';
import '../../../../domain/entities/profile.dart';
import '../../../../l10n/app_localizations.dart';
import 'buddy_chip.dart';

/// Photo, name, city and languages at the top of a diver's page.
class DiverHeader extends StatelessWidget {
  const DiverHeader({super.key, required this.name, this.profile, this.onAvatarTap, this.uploading = false});

  final String name;
  final Profile? profile;
  final VoidCallback? onAvatarTap;
  final bool uploading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = profile;
    final place = p?.location ?? '';
    Widget avatar = BuddyAvatar(name: name, url: p?.avatarUrl, radius: 38);
    if (uploading) {
      avatar = Stack(
        alignment: Alignment.center,
        children: [avatar, const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 2.5))],
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        children: [
          if (onAvatarTap != null)
            Semantics(button: true, child: GestureDetector(onTap: onAvatarTap, child: avatar))
          else
            avatar,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: theme.textTheme.titleLarge?.copyWith(fontSize: 24, fontWeight: FontWeight.w700)),
                if (place.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(place, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Bio, then dive count and level as two equal tiles, then languages and member since: the layout from the first release.
class DiverSummaryCard extends StatelessWidget {
  const DiverSummaryCard({super.key, required this.profile, required this.diveCount, this.onAddLevel});

  final Profile profile;
  final int diveCount;

  /// Only on the diver's own profile: an empty level tile then invites adding one.
  final VoidCallback? onAddLevel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final bio = profile.bio?.trim() ?? '';
    final level = profile.certificationLevel;
    final hasLevel = level?.isNotEmpty ?? false;
    final box = BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(16));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (bio.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(18),
              decoration: box,
              child: Text(bio, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              Expanded(child: _StatTile(value: '$diveCount', label: l10n.divesLabel)),
              const SizedBox(width: 12),
              Expanded(
                child: _StatTile(
                  value: hasLevel ? certificationLevelAbbreviation(level) : (onAddLevel != null ? l10n.addCertificate : '—'),
                  label: l10n.level,
                  onTap: hasLevel ? null : onAddLevel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DecoratedBox(
            decoration: box,
            child: Column(
              children: [
                ProfileInfoRow(label: l10n.languagesLabel, value: profile.languages.isNotEmpty ? profile.languages : '—'),
                Divider(height: 1, color: theme.colorScheme.outlineVariant.withValues(alpha: .5)),
                ProfileInfoRow(label: l10n.memberSinceLabel, value: '${profile.memberSince.year}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label, this.onTap});

  final String value;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Column(
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  maxLines: 1,
                  style: onTap != null
                      ? theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)
                      : theme.textTheme.titleLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w600, height: 1.2),
                ),
              ),
              const SizedBox(height: 2),
              Text(label, style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}

/// A titled white group of rows, as on the profile.
class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key, this.title, this.action, required this.children});

  final String? title;
  final Widget? action;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            SizedBox(
              height: 44,
              child: Row(
                children: [
                  Expanded(child: Text(title!, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17))),
                  ?action,
                ],
              ),
            ),
          Material(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) Divider(height: 1, thickness: 1, color: theme.colorScheme.outlineVariant.withValues(alpha: .5)),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One row of a [ProfileSection]: icon, title, a line under it, and a chevron when it opens something.
class ProfileRow extends StatelessWidget {
  const ProfileRow({super.key, this.icon, required this.title, this.subtitle, this.onTap});

  final IconData? icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 62),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              if (icon != null) ...[Icon(icon, color: theme.colorScheme.primary), const SizedBox(width: 14)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                    if (subtitle?.isNotEmpty ?? false)
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
              if (onTap != null) Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// A label on the left and its value on the right, as in the profile's info card.
class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
