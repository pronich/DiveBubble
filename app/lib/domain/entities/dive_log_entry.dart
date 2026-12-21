import 'package:dive_computer/dive_computer.dart';

/// Which computer values a chart read over Bluetooth keeps; 2 added CNS and GF99. Bump it when it keeps more.
const currentChartVersion = 2;

/// Entirely separate from Profile.diveCount (the self-reported "unlogged dives" number); the two are simply summed in the UI, never reconciled.
class DiveLogEntry {
  const DiveLogEntry({
    required this.id,
    this.tripId,
    required this.source,
    required this.divedAt,
    this.maxDepthM,
    this.avgDepthM,
    this.durationMinutes,
    this.minTemperatureC,
    this.country,
    this.siteName,
    this.latitude,
    this.longitude,
    this.notes,
    this.profileSamples = const [],
    this.gases = const [],
    this.buddies = const [],
    this.utcOffsetMinutes,
    this.photoUrl,
    this.computerDiveId,
    this.chartVersion,
    this.groupId,
    this.sharedByUserId,
    this.sharedByName,
    this.groupMembers = const [],
    required this.createdAt,
    this.localPhotoPath,
    this.isPending = false,
    this.syncError,
  });

  /// A dive typed in by hand, dated in the phone's current time zone.
  factory DiveLogEntry.manual({required String id, required DiveDraft draft}) => DiveLogEntry(
    id: id,
    source: 'manual',
    divedAt: draft.divedAt,
    utcOffsetMinutes: draft.divedAt.toLocal().timeZoneOffset.inMinutes,
    createdAt: DateTime.now(),
  ).withDraft(draft);

  /// A dive read from a computer, whose clock has no time zone: the phone's own is assumed.
  factory DiveLogEntry.fromComputer(ComputerDive dive, {required String id, required String computerDiveId}) =>
      DiveLogEntry(
        id: id,
        source: 'imported',
        divedAt: dive.start,
        utcOffsetMinutes: dive.start.timeZoneOffset.inMinutes,
        createdAt: DateTime.now(),
      ).withComputerDive(dive, computerDiveId);

  final String id;
  final String? tripId;
  final String source; // 'manual' | 'imported'
  final DateTime divedAt;
  final double? maxDepthM;
  // Only ever set by an importer that actually knows it; there's no manual-entry field for this.
  final double? avgDepthM;
  final int? durationMinutes;
  final double? minTemperatureC;
  final String? country;
  final String? siteName;
  final double? latitude;
  final double? longitude;
  final String? notes;
  final List<DiveProfileSample> profileSamples;

  /// In order of use; empty when the source didn't say.
  final List<DiveGas> gases;

  /// Names as typed, and people from the buddy list who get the dive suggested.
  final List<DiveBuddy> buddies;

  /// The dive site's clock offset; null on dives logged before it was stored.
  final int? utcOffsetMinutes;
  final String? photoUrl;

  /// Which dive on which computer this is, so it is never loaded twice; null unless read over Bluetooth.
  final String? computerDiveId;

  /// [currentChartVersion] when the chart was read; null on charts read before 2.1.
  final int? chartVersion;

  /// Shared by every diver's entry of the same dive; set when its QR is shown or scanned.
  final String? groupId;

  /// Whose QR or suggestion the dive came from.
  final String? sharedByUserId;
  final String? sharedByName;

  /// Other people's entries of this dive, as the server last reported them.
  final List<DiveGroupMember> groupMembers;
  final DateTime createdAt;

  // Known only to this phone, never sent or stored with the dive itself.

  /// A photo that hasn't been uploaded yet; wins over [photoUrl].
  final String? localPhotoPath;

  /// Has changes the server doesn't have yet.
  final bool isPending;

  /// Why the server refused those changes, when it did.
  final String? syncError;

  bool get isImported => source == 'imported';
  bool get hasPhoto => localPhotoPath != null || photoUrl != null;

  /// The dive's own wall clock, so it reads the same wherever the phone is now.
  DateTime get localTime =>
      utcOffsetMinutes == null ? divedAt.toLocal() : divedAt.toUtc().add(Duration(minutes: utcOffsetMinutes!));

  /// Turns an edited wall-clock time back into the moment it stands for.
  DateTime instantFor(DateTime wall) => utcOffsetMinutes == null
      ? DateTime(wall.year, wall.month, wall.day, wall.hour, wall.minute)
      : DateTime.utc(
          wall.year,
          wall.month,
          wall.day,
          wall.hour,
          wall.minute,
        ).subtract(Duration(minutes: utcOffsetMinutes!));

  /// Whether the computer reported NDL or deco at all; without it the app says nothing about deco.
  bool get hasDecoData => profileSamples.any((s) => s.ndlSeconds != null || s.inDeco);

  /// Mandatory stop depths in whole metres, deepest first.
  List<int> get decoStops => {
    for (final s in profileSamples)
      if (s.inDeco) s.stopDepthM!.round(),
  }.toList()..sort((a, b) => b - a);

  /// "{country} - {site}", or whichever half is present, or null if neither is.
  String? get locationText {
    final parts = [country, siteName].where((s) => s?.isNotEmpty ?? false).toList();
    return parts.isEmpty ? null : parts.join(' - ');
  }

  /// Only meaningful for a dive with a full profile — a manual entry has no field for this beyond hand-typed minTemperatureC.
  double? get maxTemperatureC {
    final temps = profileSamples.map((s) => s.temperatureC).whereType<double>();
    return temps.isEmpty ? null : temps.reduce((a, b) => a > b ? a : b);
  }

  /// Takes everything the computer measured. Place, photo, buddies, notes and a gas the diver chose stay theirs.
  DiveLogEntry withComputerDive(ComputerDive dive, String computerDiveId) => DiveLogEntry(
    id: id,
    tripId: tripId,
    source: 'imported',
    divedAt: instantFor(dive.start).add(Duration(seconds: dive.start.second)),
    maxDepthM: _tenths(dive.maxDepth),
    avgDepthM: dive.averageDepth == null ? null : _tenths(dive.averageDepth!),
    durationMinutes: dive.seconds ~/ 60,
    minTemperatureC: dive.minTemperature ?? minTemperatureC,
    country: country,
    siteName: siteName,
    latitude: latitude,
    longitude: longitude,
    notes: notes,
    profileSamples: _samplesOf(dive),
    gases: gases.isNotEmpty ? gases : [for (final g in dive.gases) DiveGas(o2: g.o2, he: g.he)],
    buddies: buddies,
    utcOffsetMinutes: utcOffsetMinutes,
    photoUrl: photoUrl,
    computerDiveId: computerDiveId,
    chartVersion: currentChartVersion,
    groupId: groupId,
    sharedByUserId: sharedByUserId,
    sharedByName: sharedByName,
    groupMembers: groupMembers,
    createdAt: createdAt,
  );

  static double _tenths(double value) => (value * 10).round() / 10;

  static List<DiveProfileSample> _samplesOf(ComputerDive dive) => [
    for (final s in dive.samples)
      DiveProfileSample(
        offsetSeconds: s.seconds,
        depthM: _tenths(s.depth),
        temperatureC: s.temperature,
        ndlSeconds: s.ndl,
        stopDepthM: s.stop,
        cnsPercent: s.cns,
        gf99: s.gf99,
      ),
  ];

  /// A chart read before the app kept everything it keeps now.
  bool get hasOutdatedChart => profileSamples.isNotEmpty && (chartVersion ?? 1) < currentChartVersion;

  /// The same dive with a newer read of its chart; everything the diver may have edited stays.
  DiveLogEntry withRefreshedChart(ComputerDive dive) => DiveLogEntry.fromJson({
    ...toJson(),
    'profileSamples': [for (final s in _samplesOf(dive)) s.toJson()],
    'chartVersion': currentChartVersion,
  });

  DiveLogEntry withDraft(DiveDraft d) => DiveLogEntry(
    id: id,
    tripId: tripId,
    source: source,
    divedAt: d.divedAt,
    maxDepthM: d.maxDepthM,
    avgDepthM: avgDepthM,
    durationMinutes: d.durationMinutes,
    minTemperatureC: d.minTemperatureC,
    country: d.country,
    siteName: d.siteName,
    latitude: latitude,
    longitude: longitude,
    notes: d.notes,
    profileSamples: profileSamples,
    gases: d.gases,
    buddies: d.buddies,
    utcOffsetMinutes: utcOffsetMinutes,
    photoUrl: photoUrl,
    computerDiveId: computerDiveId,
    chartVersion: chartVersion,
    groupId: groupId,
    sharedByUserId: sharedByUserId,
    sharedByName: sharedByName,
    groupMembers: groupMembers,
    createdAt: createdAt,
  );

  /// The same dive with this phone's own view of its photo and upload state.
  DiveLogEntry withLocalState({
    required String? photoUrl,
    String? localPhotoPath,
    bool isPending = false,
    String? syncError,
  }) => DiveLogEntry(
    id: id,
    tripId: tripId,
    source: source,
    divedAt: divedAt,
    maxDepthM: maxDepthM,
    avgDepthM: avgDepthM,
    durationMinutes: durationMinutes,
    minTemperatureC: minTemperatureC,
    country: country,
    siteName: siteName,
    latitude: latitude,
    longitude: longitude,
    notes: notes,
    profileSamples: profileSamples,
    gases: gases,
    buddies: buddies,
    utcOffsetMinutes: utcOffsetMinutes,
    photoUrl: photoUrl,
    computerDiveId: computerDiveId,
    chartVersion: chartVersion,
    groupId: groupId,
    sharedByUserId: sharedByUserId,
    sharedByName: sharedByName,
    groupMembers: groupMembers,
    createdAt: createdAt,
    localPhotoPath: localPhotoPath,
    isPending: isPending,
    syncError: syncError,
  );

  /// The same dive in another group, or in none; [sharedBy] is kept unless given.
  DiveLogEntry inGroup(String? group, {String? sharedByUserId, String? sharedByName}) => DiveLogEntry.fromJson({
    ...toJson(),
    'groupId': group,
    if (group == null) 'groupMembers': const <Object>[],
    if (sharedByUserId != null) 'sharedByUserId': sharedByUserId,
    if (sharedByName != null) 'sharedByName': sharedByName,
  });

  factory DiveLogEntry.fromJson(Map<String, dynamic> json) => DiveLogEntry(
    id: json['id'] as String,
    tripId: json['tripId'] as String?,
    source: json['source'] as String,
    divedAt: DateTime.parse(json['divedAt'] as String),
    maxDepthM: (json['maxDepthM'] as num?)?.toDouble(),
    avgDepthM: (json['avgDepthM'] as num?)?.toDouble(),
    durationMinutes: json['durationMinutes'] as int?,
    minTemperatureC: (json['minTemperatureC'] as num?)?.toDouble(),
    country: json['country'] as String?,
    siteName: json['siteName'] as String?,
    latitude: (json['latitude'] as num?)?.toDouble(),
    longitude: (json['longitude'] as num?)?.toDouble(),
    notes: json['notes'] as String?,
    profileSamples: (json['profileSamples'] as List<dynamic>? ?? [])
        .map((e) => DiveProfileSample.fromJson(e as Map<String, dynamic>))
        .toList(),
    gases: (json['gases'] as List<dynamic>? ?? []).map((e) => DiveGas.fromJson(e as Map<String, dynamic>)).toList(),
    buddies: (json['buddies'] as List<dynamic>? ?? [])
        .map((e) => DiveBuddy.fromJson(e as Map<String, dynamic>))
        .toList(),
    utcOffsetMinutes: json['utcOffsetMinutes'] as int?,
    photoUrl: json['photoUrl'] as String?,
    computerDiveId: json['computerDiveId'] as String?,
    chartVersion: json['chartVersion'] as int?,
    groupId: json['groupId'] as String?,
    sharedByUserId: json['sharedByUserId'] as String?,
    sharedByName: json['sharedByName'] as String?,
    groupMembers: (json['groupMembers'] as List<dynamic>? ?? [])
        .map((e) => DiveGroupMember.fromJson(e as Map<String, dynamic>))
        .toList(),
    createdAt: DateTime.parse(json['createdAt'] as String),
  );

  /// Same shape as the server's, so one parser reads both a reply and the copy kept on the phone.
  Map<String, dynamic> toJson() => {
    'id': id,
    if (tripId != null) 'tripId': tripId,
    'source': source,
    'divedAt': divedAt.toUtc().toIso8601String(),
    if (maxDepthM != null) 'maxDepthM': maxDepthM,
    if (avgDepthM != null) 'avgDepthM': avgDepthM,
    if (durationMinutes != null) 'durationMinutes': durationMinutes,
    if (minTemperatureC != null) 'minTemperatureC': minTemperatureC,
    if (country != null) 'country': country,
    if (siteName != null) 'siteName': siteName,
    if (latitude != null) 'latitude': latitude,
    if (longitude != null) 'longitude': longitude,
    if (notes != null) 'notes': notes,
    if (profileSamples.isNotEmpty) 'profileSamples': [for (final s in profileSamples) s.toJson()],
    'gases': [for (final g in gases) g.toJson()],
    'buddies': [for (final b in buddies) b.toJson()],
    if (utcOffsetMinutes != null) 'utcOffsetMinutes': utcOffsetMinutes,
    if (photoUrl != null) 'photoUrl': photoUrl,
    if (computerDiveId != null) 'computerDiveId': computerDiveId,
    if (chartVersion != null) 'chartVersion': chartVersion,
    // Always sent: null tells the server the diver left the dive.
    'groupId': groupId,
    if (sharedByUserId != null) 'sharedByUserId': sharedByUserId,
    if (sharedByName != null) 'sharedByName': sharedByName,
    if (groupMembers.isNotEmpty) 'groupMembers': [for (final m in groupMembers) m.toJson()],
    'createdAt': createdAt.toUtc().toIso8601String(),
  };
}

/// Everything the dive form can change.
class DiveDraft {
  const DiveDraft({
    required this.divedAt,
    this.maxDepthM,
    this.durationMinutes,
    this.minTemperatureC,
    this.country,
    this.siteName,
    this.notes,
    this.gases = const [],
    this.buddies = const [],
  });

  /// The dive as it is, with another place.
  factory DiveDraft.at(DiveLogEntry e, {required String? siteName, required String? country}) => DiveDraft(
    divedAt: e.divedAt,
    maxDepthM: e.maxDepthM,
    durationMinutes: e.durationMinutes,
    minTemperatureC: e.minTemperatureC,
    country: country,
    siteName: siteName,
    notes: e.notes,
    gases: e.gases,
    buddies: e.buddies,
  );

  final DateTime divedAt;
  final double? maxDepthM;
  final int? durationMinutes;
  final double? minTemperatureC;
  final String? country;
  final String? siteName;
  final String? notes;
  final List<DiveGas> gases;
  final List<DiveBuddy> buddies;
}

class DiveProfileSample {
  const DiveProfileSample({
    required this.offsetSeconds,
    required this.depthM,
    this.temperatureC,
    this.ndlSeconds,
    this.stopDepthM,
    this.cnsPercent,
    this.ppo2,
    this.gf99,
    this.n2LoadPercent,
  });

  final int offsetSeconds;
  final double depthM;
  final double? temperatureC;

  /// Null in deco and when the computer gave no value.
  final int? ndlSeconds;
  final double? stopDepthM;
  // Only what the computer wrote: CNS and GF99 (Shearwater), ppO2 and N2 load (Garmin).
  final int? cnsPercent;
  final double? ppo2;
  final int? gf99;
  final int? n2LoadPercent;

  bool get inDeco => (stopDepthM ?? 0) > 0;

  factory DiveProfileSample.fromJson(Map<String, dynamic> json) => DiveProfileSample(
    offsetSeconds: json['offsetSeconds'] as int,
    depthM: (json['depthM'] as num).toDouble(),
    temperatureC: (json['temperatureC'] as num?)?.toDouble(),
    ndlSeconds: json['ndlSeconds'] as int?,
    stopDepthM: (json['stopDepthM'] as num?)?.toDouble(),
    cnsPercent: json['cnsPercent'] as int?,
    ppo2: (json['ppo2'] as num?)?.toDouble(),
    gf99: json['gf99'] as int?,
    n2LoadPercent: json['n2LoadPercent'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'offsetSeconds': offsetSeconds,
    'depthM': depthM,
    if (temperatureC != null) 'temperatureC': temperatureC,
    if (ndlSeconds != null) 'ndlSeconds': ndlSeconds,
    if (stopDepthM != null) 'stopDepthM': stopDepthM,
    if (cnsPercent != null) 'cnsPercent': cnsPercent,
    if (ppo2 != null) 'ppo2': ppo2,
    if (gf99 != null) 'gf99': gf99,
    if (n2LoadPercent != null) 'n2LoadPercent': n2LoadPercent,
  };
}

/// A breathing mix in whole percent.
class DiveGas {
  const DiveGas({required this.o2, this.he = 0});

  final int o2;
  final int he;

  bool get isAir => he == 0 && (o2 == 21 || o2 == 0);

  factory DiveGas.fromJson(Map<String, dynamic> json) => DiveGas(o2: json['o2'] as int, he: json['he'] as int? ?? 0);

  Map<String, dynamic> toJson() => {'o2': o2, 'he': he};

  @override
  bool operator ==(Object other) => other is DiveGas && other.o2 == o2 && other.he == he;

  @override
  int get hashCode => Object.hash(o2, he);
}

/// Surfaced as "N new, M already logged" rather than assuming every dive in the file was fresh (backend dedups by dived_at).
class DiveLogImportResult {
  const DiveLogImportResult({required this.imported, required this.skipped, this.completed = 0});

  final int imported;
  final int skipped;

  /// Dives already in the log without a chart that got the file's.
  final int completed;

  factory DiveLogImportResult.fromJson(Map<String, dynamic> json) => DiveLogImportResult(
    imported: json['imported'] as int,
    skipped: json['skipped'] as int,
    completed: json['completed'] as int? ?? 0,
  );
}

/// Someone on the dive: a typed name, or a person from the buddy list when [userId] is set.
class DiveBuddy {
  const DiveBuddy({required this.name, this.userId});

  final String name;
  final String? userId;

  bool sameAs(DiveBuddy other) =>
      userId != null || other.userId != null ? userId == other.userId : name.toLowerCase() == other.name.toLowerCase();

  factory DiveBuddy.fromJson(Map<String, dynamic> json) =>
      DiveBuddy(name: json['name'] as String, userId: json['userId'] as String?);

  Map<String, dynamic> toJson() => {'name': name, if (userId != null) 'userId': userId};
}

/// Another diver's entry of the same dive.
class DiveGroupMember {
  const DiveGroupMember({required this.entryId, required this.userId, required this.name, this.avatarUrl});

  final String entryId;
  final String userId;
  final String name;
  final String? avatarUrl;

  factory DiveGroupMember.fromJson(Map<String, dynamic> json) => DiveGroupMember(
    entryId: json['entryId'] as String,
    userId: json['userId'] as String,
    name: json['name'] as String,
    avatarUrl: json['avatarUrl'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'entryId': entryId,
    'userId': userId,
    'name': name,
    if (avatarUrl != null) 'avatarUrl': avatarUrl,
  };
}
