import 'package:flutter/material.dart';

import '../../../../domain/certification_level.dart';
import '../../../../domain/entities/profile.dart';
import '../../../../l10n/app_localizations.dart';
import 'buddy_chip.dart';
import 'dive_log_detail_page.dart';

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
    final place = [
      if (p?.location?.isNotEmpty ?? false) p!.location!,
      if (p?.languages.isNotEmpty ?? false) p!.languages,
    ].join(' · ');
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

/// Dive count, level and bio on a white card.
class DiverSummaryCard extends StatelessWidget {
  const DiverSummaryCard({super.key, required this.diveCount, this.level, this.bio});

  final int diveCount;
  final String? level;
  final String? bio;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = bio?.trim() ?? '';
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: DiveMetric('$diveCount', l10n.divesLabel)),
              if (level?.isNotEmpty ?? false)
                Expanded(flex: 2, child: DiveMetric(certificationLevelAbbreviation(level), l10n.level)),
            ],
          ),
          if (text.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(text, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
          ],
        ],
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
