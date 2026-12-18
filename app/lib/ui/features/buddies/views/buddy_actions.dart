import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';

import '../../../../domain/dive_links.dart';
import '../../../../domain/entities/dive_buddies.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/dive_log_detail_page.dart';
import 'add_buddy_page.dart';
import 'buddies_page.dart';
import 'buddy_page.dart';
import 'share_profile_page.dart';
import 'dive_qr_page.dart';
import 'shared_dive_page.dart';

// Entry points shared by the home, the dive screen, the profile, links and pushes.

Future<void> openDiveQr(BuildContext context, ProfileViewModel viewModel, {String? entryId, bool scan = false}) async {
  if (!await viewModel.ensureAccount(AppLocalizations.of(context).signInToLinkReason) || !context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => DiveQrPage(viewModel: viewModel, entryId: entryId, startScanning: scan)),
  );
}

Future<void> openBuddies(BuildContext context, ProfileViewModel viewModel) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => BuddiesPage(viewModel: viewModel)));

Future<void> openMyBuddyCode(BuildContext context, ProfileViewModel viewModel) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ShareProfilePage(viewModel: viewModel)));

Future<void> openBuddy(BuildContext context, ProfileViewModel viewModel, {required String userId, required String name}) =>
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => BuddyPage(viewModel: viewModel, userId: userId, name: name)),
    );

/// The diver's own dive as a buddy will see it.
SharedDive sharedDiveOf(ProfileViewModel viewModel, DiveLogEntry e, String groupId) => SharedDive(
  id: e.id,
  groupId: groupId,
  userId: viewModel.userId ?? '',
  name: viewModel.nameInLinks,
  divedAt: e.divedAt,
  utcOffsetMinutes: e.utcOffsetMinutes,
  country: e.country,
  siteName: e.siteName,
  maxDepthM: e.maxDepthM,
  durationMinutes: e.durationMinutes,
);

/// Opens what a scanned QR or a tapped link points at. [replace] swaps out the scanner.
Future<void> openCode(BuildContext context, ProfileViewModel viewModel, DiveBubbleCode code, {bool replace = false}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  void say(String text) => messenger.showSnackBar(SnackBar(content: Text(text)));
  Future<void> show(Widget page) {
    final route = MaterialPageRoute<void>(builder: (_) => page);
    return replace ? navigator.pushReplacement(route) : navigator.push(route);
  }

  switch (code) {
    case ProfileCode(:final userId, :final name):
      if (userId == viewModel.userId) return say(l10n.ownProfileScanned);
      final buddy = viewModel.buddies?.buddies.where((b) => b.userId == userId).firstOrNull;
      if (buddy != null) return show(BuddyPage(viewModel: viewModel, userId: userId, name: buddy.name));
      return show(AddBuddyPage(viewModel: viewModel, userId: userId, name: name));
    case DiveCode(:final entryId, :final dive):
      SharedDive shared;
      try {
        shared = dive ?? await viewModel.buddies!.sharedDive(entryId);
      } catch (e) {
        return say(l10n.couldNotOpenDive(e.toString()));
      }
      if (shared.userId == viewModel.userId) return say(l10n.ownDiveScanned);
      final linked = viewModel.diveLog.where((e) => e.groupId == shared.groupId).firstOrNull;
      if (linked != null) {
        say(l10n.diveAlreadyInLog);
        return show(DiveLogDetailPage(viewModel: viewModel, entryId: linked.id));
      }
      return show(SharedDivePage(viewModel: viewModel, dive: shared));
  }
}

/// The system share sheet, anchored to [context]'s widget on iPad.
Future<void> shareText(BuildContext context, String text) async {
  final box = context.findRenderObject() as RenderBox?;
  final origin = box == null || !box.hasSize ? null : box.localToGlobal(Offset.zero) & box.size;
  await SharePlus.instance.share(ShareParams(text: text, sharePositionOrigin: origin));
}
