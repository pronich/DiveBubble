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
    this.utcOffsetMinutes,
    required this.createdAt,
  });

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
  // Gated by source in the UI rather than by this being empty, since an import with a sparse waypoint section is still "imported", just without a chart.
  final List<DiveProfileSample> profileSamples;
  final DateTime createdAt;
  /// In order of use; empty when the source didn't say.
  final List<DiveGas> gases;
  /// The dive site's clock offset; null on dives logged before it was stored.
  final int? utcOffsetMinutes;

  /// The dive's own wall clock, so it reads the same wherever the phone is now.
  DateTime get localTime =>
      utcOffsetMinutes == null ? divedAt.toLocal() : divedAt.toUtc().add(Duration(minutes: utcOffsetMinutes!));

  /// Turns an edited wall-clock time back into the moment it stands for.
  DateTime instantFor(DateTime wall) => utcOffsetMinutes == null
      ? DateTime(wall.year, wall.month, wall.day, wall.hour, wall.minute)
      : DateTime.utc(wall.year, wall.month, wall.day, wall.hour, wall.minute)
            .subtract(Duration(minutes: utcOffsetMinutes!));

  /// Whether the computer reported NDL or deco at all; without it the app says nothing about deco.
  bool get hasDecoData => profileSamples.any((s) => s.ndlSeconds != null || s.inDeco);

  /// Mandatory stop depths in whole metres, deepest first.
  List<int> get decoStops =>
      {for (final s in profileSamples) if (s.inDeco) s.stopDepthM!.round()}.toList()..sort((a, b) => b - a);

  bool get isImported => source == 'imported';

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
    createdAt: DateTime.parse(json['createdAt'] as String),
    gases: (json['gases'] as List<dynamic>? ?? [])
        .map((e) => DiveGas.fromJson(e as Map<String, dynamic>))
        .toList(),
    utcOffsetMinutes: json['utcOffsetMinutes'] as int?,
  );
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
}

/// A breathing mix in whole percent.
class DiveGas {
  const DiveGas({required this.o2, this.he = 0});

  final int o2;
  final int he;

  bool get isAir => he == 0 && (o2 == 21 || o2 == 0);

  factory DiveGas.fromJson(Map<String, dynamic> json) =>
      DiveGas(o2: json['o2'] as int, he: json['he'] as int? ?? 0);
}

/// Surfaced as "N new, M already logged" rather than assuming every dive in the file was fresh (backend dedups by dived_at).
class DiveLogImportResult {
  const DiveLogImportResult({required this.imported, required this.skipped});

  final int imported;
  final int skipped;

  factory DiveLogImportResult.fromJson(Map<String, dynamic> json) =>
      DiveLogImportResult(imported: json['imported'] as int, skipped: json['skipped'] as int);
}
