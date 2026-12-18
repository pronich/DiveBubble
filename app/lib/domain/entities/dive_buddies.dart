import 'dive_log_entry.dart';

/// Someone in the diver's buddy list.
class BuddyAccount {
  const BuddyAccount({
    required this.userId,
    required this.name,
    this.avatarUrl,
    this.certificationLevel,
    this.diveCount = 0,
    this.sharedDives = 0,
    this.lastSharedAt,
  });

  final String userId;
  final String name;
  final String? avatarUrl;
  final String? certificationLevel;
  final int diveCount;
  final int sharedDives;
  final DateTime? lastSharedAt;

  factory BuddyAccount.fromJson(Map<String, dynamic> json) => BuddyAccount(
    userId: json['userId'] as String,
    name: json['name'] as String,
    avatarUrl: json['avatarUrl'] as String?,
    certificationLevel: json['certificationLevel'] as String?,
    diveCount: json['diveCount'] as int? ?? 0,
    sharedDives: json['sharedDives'] as int? ?? 0,
    lastSharedAt: json['lastSharedAt'] == null ? null : DateTime.parse(json['lastSharedAt'] as String),
  );
}

/// Someone who asked to be in the diver's buddy list.
class BuddyRequestIn {
  const BuddyRequestIn({required this.userId, required this.name, this.avatarUrl, required this.createdAt});

  final String userId;
  final String name;
  final String? avatarUrl;
  final DateTime createdAt;

  factory BuddyRequestIn.fromJson(Map<String, dynamic> json) => BuddyRequestIn(
    userId: json['userId'] as String,
    name: json['name'] as String,
    avatarUrl: json['avatarUrl'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}

/// A buddy's dive as others may see it: from a QR, a link or a suggestion. No notes.
class SharedDive {
  const SharedDive({
    required this.id,
    required this.groupId,
    required this.userId,
    required this.name,
    required this.divedAt,
    this.utcOffsetMinutes,
    this.country,
    this.siteName,
    this.maxDepthM,
    this.durationMinutes,
    this.photoUrl,
    this.depths = const [],
  });

  final String id;
  final String groupId;
  final String userId;

  /// The sharer's name.
  final String name;
  final DateTime divedAt;
  final int? utcOffsetMinutes;
  final String? country;
  final String? siteName;
  final double? maxDepthM;
  final int? durationMinutes;
  final String? photoUrl;

  /// (seconds, metres) pairs for a small chart; empty from a QR.
  final List<(int, double)> depths;

  DateTime get localTime =>
      utcOffsetMinutes == null ? divedAt.toLocal() : divedAt.toUtc().add(Duration(minutes: utcOffsetMinutes!));

  String? get locationText {
    final parts = [country, siteName].where((s) => s?.isNotEmpty ?? false).toList();
    return parts.isEmpty ? null : parts.join(' - ');
  }

  /// What lands in the diver's own log when they take this dive.
  DiveDraft toDraft() => DiveDraft(
    divedAt: divedAt,
    maxDepthM: maxDepthM,
    durationMinutes: durationMinutes,
    country: country,
    siteName: siteName,
  );

  factory SharedDive.fromJson(Map<String, dynamic> json) => SharedDive(
    id: json['id'] as String,
    groupId: json['groupId'] as String,
    userId: json['userId'] as String,
    name: json['name'] as String? ?? '',
    divedAt: DateTime.parse(json['divedAt'] as String),
    utcOffsetMinutes: json['utcOffsetMinutes'] as int?,
    country: json['country'] as String?,
    siteName: json['siteName'] as String?,
    maxDepthM: (json['maxDepthM'] as num?)?.toDouble(),
    durationMinutes: json['durationMinutes'] as int?,
    photoUrl: json['photoUrl'] as String?,
    depths: [
      for (final p in (json['depths'] as List<dynamic>? ?? const []).cast<List<dynamic>>())
        ((p[0] as num).toInt(), (p[1] as num).toDouble()),
    ],
  );
}

/// A dive a buddy tagged this diver on.
class DiveProposal {
  const DiveProposal({required this.id, required this.createdAt, required this.dive});

  final String id;
  final DateTime createdAt;
  final SharedDive dive;

  factory DiveProposal.fromJson(Map<String, dynamic> json) => DiveProposal(
    id: json['id'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    dive: SharedDive.fromJson(json['dive'] as Map<String, dynamic>),
  );
}

/// A buddy's entry of a dive both of them logged, with the diver's own entry of it.
class DiveWithBuddy {
  const DiveWithBuddy({required this.myEntryId, required this.dive});

  /// Null for a dive from the buddy's open log that the diver wasn't on.
  final String? myEntryId;
  final DiveLogEntry dive;

  factory DiveWithBuddy.fromJson(Map<String, dynamic> json) => DiveWithBuddy(
    myEntryId: json['myEntryId'] as String?,
    dive: DiveLogEntry.fromJson(json['dive'] as Map<String, dynamic>),
  );
}
