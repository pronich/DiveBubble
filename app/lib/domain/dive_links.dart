import 'dart:convert';

import 'entities/dive_buddies.dart';

/// Links and QR codes for dives and divers. The dive itself rides in the fragment, so a QR works on a boat with no signal; browsers never send the fragment to the server.
const diveLinkHost = 'divebubble.io';

sealed class DiveBubbleCode {
  const DiveBubbleCode();

  /// Reads a scanned or opened link; null when it isn't ours.
  static DiveBubbleCode? parse(String text) {
    final uri = Uri.tryParse(text.trim());
    if (uri == null || (uri.host != diveLinkHost && uri.host != 'www.$diveLinkHost')) return null;
    final s = uri.pathSegments;
    if (s.length != 2 || !_isId(s[1])) return null;
    final data = _decode(uri.fragment);
    return switch (s[0]) {
      'd' => DiveCode(entryId: s[1], dive: data == null ? null : _dive(s[1], data)),
      'u' => ProfileCode(userId: s[1], name: data?['n'] as String?),
      _ => null,
    };
  }

  static bool _isId(String s) => RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(s);

  static Map<String, dynamic>? _decode(String fragment) {
    if (fragment.isEmpty) return null;
    try {
      return jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(fragment)))) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  static SharedDive? _dive(String entryId, Map<String, dynamic> d) {
    if (d['g'] is! String || d['u'] is! String || d['t'] is! int) return null;
    return SharedDive(
      id: entryId,
      groupId: d['g'] as String,
      userId: d['u'] as String,
      name: d['n'] as String? ?? '',
      divedAt: DateTime.fromMillisecondsSinceEpoch((d['t'] as int) * 1000, isUtc: true),
      utcOffsetMinutes: d['o'] as int?,
      siteName: d['s'] as String?,
      country: d['c'] as String?,
      maxDepthM: (d['d'] as num?)?.toDouble(),
      durationMinutes: d['m'] as int?,
    );
  }
}

class DiveCode extends DiveBubbleCode {
  const DiveCode({required this.entryId, this.dive});

  final String entryId;

  /// Null when the link came without its fragment; then the server has to be asked.
  final SharedDive? dive;
}

class ProfileCode extends DiveBubbleCode {
  const ProfileCode({required this.userId, this.name});

  final String userId;
  final String? name;
}

String _fragment(Map<String, Object?> data) =>
    base64Url.encode(utf8.encode(jsonEncode({...data}..removeWhere((_, v) => v == null)))).replaceAll('=', '');

/// Only the first name: the link may end up in a browser.
String firstNameOf(String name) => name.trim().split(RegExp(r'\s+')).first;

String diveLink(SharedDive d) =>
    'https://$diveLinkHost/d/${d.id}#${_fragment({
      'g': d.groupId,
      'u': d.userId,
      'n': firstNameOf(d.name),
      't': d.divedAt.millisecondsSinceEpoch ~/ 1000,
      'o': d.utcOffsetMinutes,
      's': d.siteName,
      'c': d.country,
      'd': d.maxDepthM,
      'm': d.durationMinutes,
    })}';

String profileLink(String userId, String name) => 'https://$diveLinkHost/u/$userId#${_fragment({'n': firstNameOf(name)})}';
