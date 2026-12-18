import 'package:flutter/foundation.dart';

import '../../../domain/dive_links.dart';

/// What a link or a notification asks the dive log to open.
sealed class DiveInboxItem {
  const DiveInboxItem();
}

/// A dive or profile link, opened or scanned.
class OpenCode extends DiveInboxItem {
  const OpenCode(this.code);

  final DiveBubbleCode code;
}

/// A buddy request arrived.
class OpenBuddies extends DiveInboxItem {
  const OpenBuddies();
}

/// A buddy suggested a dive.
class OpenProposals extends DiveInboxItem {
  const OpenProposals({this.entryId});

  /// The suggested dive, opened straight away when it's known.
  final String? entryId;
}

/// A dive log file shared into the app from another one, such as Garmin Connect.
class ImportDiveFile extends DiveInboxItem {
  const ImportDiveFile(this.path);

  final String path;
}

/// Handed from main.dart, which receives links and pushes, to the shell, which has the dive log.
class DiveInbox extends ValueNotifier<DiveInboxItem?> {
  DiveInbox() : super(null);

  void post(DiveInboxItem item) => value = item;

  DiveInboxItem? take() {
    final item = value;
    value = null;
    return item;
  }
}
