import 'package:dive_computer/dive_computer.dart';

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

  /// Names as typed; they are not linked to accounts.
  final List<String> buddies;

  /// The dive site's clock offset; null on dives logged before it was stored.
  final int? utcOffsetMinutes;
  final String? photoUrl;

  /// Which dive on which computer this is, so it is never loaded twice; null unless read over Bluetooth.
  final String? computerDiveId;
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
    profileSamples: [
      for (final s in dive.samples)
        DiveProfileSample(
          offsetSeconds: s.seconds,
          depthM: _tenths(s.depth),
          temperatureC: s.temperature,
          ndlSeconds: s.ndl,
          stopDepthM: s.stop,
        ),
    ],
    gases: gases.isNotEmpty ? gases : [for (final g in dive.gases) DiveGas(o2: g.o2, he: g.he)],
    buddies: buddies,
    utcOffsetMinutes: utcOffsetMinutes,
    photoUrl: photoUrl,
    computerDiveId: computerDiveId,
    createdAt: createdAt,
  );

  static double _tenths(double value) => (value * 10).round() / 10;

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
    createdAt: createdAt,
    localPhotoPath: localPhotoPath,
    isPending: isPending,
    syncError: syncError,
  );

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
    gases: (json['gases'] as List<dynamic>? ?? [])
        .map((e) => DiveGas.fromJson(e as Map<String, dynamic>))
        .toList(),
    buddies: (json['buddies'] as List<dynamic>? ?? [])
        .map((e) => (e as Map<String, dynamic>)['name'] as String)
        .toList(),
    utcOffsetMinutes: json['utcOffsetMinutes'] as int?,
    photoUrl: json['photoUrl'] as String?,
    computerDiveId: json['computerDiveId'] as String?,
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
    'buddies': [
      for (final name in buddies) {'name': name},
    ],
    if (utcOffsetMinutes != null) 'utcOffsetMinutes': utcOffsetMinutes,
    if (photoUrl != null) 'photoUrl': photoUrl,
    if (computerDiveId != null) 'computerDiveId': computerDiveId,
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
  final List<String> buddies;
}

class DiveProfileSample {
  const DiveProfileSample({required this.offsetSeconds, required this.depthM, this.temperatureC, this.ndlSeconds, this.stopDepthM});

  final int offsetSeconds;
  final double depthM;
  final double? temperatureC;
  /// Null in deco and when the computer gave no value.
  final int? ndlSeconds;
  final double? stopDepthM;

  bool get inDeco => (stopDepthM ?? 0) > 0;

  factory DiveProfileSample.fromJson(Map<String, dynamic> json) => DiveProfileSample(
    offsetSeconds: json['offsetSeconds'] as int,
    depthM: (json['depthM'] as num).toDouble(),
    temperatureC: (json['temperatureC'] as num?)?.toDouble(),
    ndlSeconds: json['ndlSeconds'] as int?,
    stopDepthM: (json['stopDepthM'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'offsetSeconds': offsetSeconds,
    'depthM': depthM,
    if (temperatureC != null) 'temperatureC': temperatureC,
    if (ndlSeconds != null) 'ndlSeconds': ndlSeconds,
    if (stopDepthM != null) 'stopDepthM': stopDepthM,
  };
}

/// A breathing mix in whole percent.
class DiveGas {
  const DiveGas({required this.o2, this.he = 0});

  final int o2;
  final int he;

  bool get isAir => he == 0 && (o2 == 21 || o2 == 0);

  factory DiveGas.fromJson(Map<String, dynamic> json) =>
      DiveGas(o2: json['o2'] as int, he: json['he'] as int? ?? 0);

  Map<String, dynamic> toJson() => {'o2': o2, 'he': he};

  @override
  bool operator ==(Object other) => other is DiveGas && other.o2 == o2 && other.he == he;

  @override
  int get hashCode => Object.hash(o2, he);
}

/// Surfaced as "N new, M already logged" rather than assuming every dive in the file was fresh (backend dedups by dived_at).
class DiveLogImportResult {
  const DiveLogImportResult({required this.imported, required this.skipped});

  final int imported;
  final int skipped;

  factory DiveLogImportResult.fromJson(Map<String, dynamic> json) =>
      DiveLogImportResult(imported: json['imported'] as int, skipped: json['skipped'] as int);
}
