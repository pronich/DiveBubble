import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/entities/dive_buddies.dart';
import 'access_token_provider.dart';
import 'auth_required_exception.dart';
import 'error_codes.dart';

/// The buddy list, dives suggested by buddies, and dives opened from a link.
class DiveBuddiesApiService {
  DiveBuddiesApiService({required this.baseUrl, required this.getAccessToken, http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final AccessTokenProvider getAccessToken;
  final http.Client _client;

  static const _timeout = Duration(seconds: 20);

  Future<Map<String, String>> _headers() async {
    final token = await getAccessToken();
    if (token == null) throw const AuthRequiredException();
    return {'Authorization': 'Bearer $token'};
  }

  Future<dynamic> _call(String method, String path, {bool auth = true, Set<int> ok = const {200}}) async {
    final request = http.Request(method, Uri.parse('$baseUrl$path'));
    if (auth) request.headers.addAll(await _headers());
    final res = await _client.send(request).then(http.Response.fromStream).timeout(_timeout);
    if (!ok.contains(res.statusCode)) throw DiveBuddiesException(res.statusCode, _message(res));
    return res.body.isEmpty ? null : jsonDecode(res.body);
  }

  String _message(http.Response res) {
    try {
      final code = (jsonDecode(res.body) as Map<String, dynamic>)['error'] as String;
      return describeErrorCode(code);
    } catch (_) {
      return 'Request failed: ${res.statusCode}';
    }
  }

  Future<(List<BuddyAccount>, List<BuddyRequestIn>)> fetchBuddies() async {
    final json = await _call('GET', '/dive-buddies') as Map<String, dynamic>;
    return (
      [for (final b in json['buddies'] as List<dynamic>) BuddyAccount.fromJson(b as Map<String, dynamic>)],
      [for (final r in json['requests'] as List<dynamic>) BuddyRequestIn.fromJson(r as Map<String, dynamic>)],
    );
  }

  Future<List<DiveProposal>> fetchProposals() async => [
    for (final p in await _call('GET', '/dive-proposals') as List<dynamic>)
      DiveProposal.fromJson(p as Map<String, dynamic>),
  ];

  /// True when the other person had already asked, so both are buddies now.
  Future<bool> requestBuddy(String userId) async =>
      (await _call('POST', '/dive-buddies/$userId') as Map<String, dynamic>)['accepted'] == true;

  Future<void> acceptBuddy(String userId) => _call('POST', '/dive-buddies/$userId/accept', ok: {204});

  Future<void> removeBuddy(String userId) => _call('DELETE', '/dive-buddies/$userId', ok: {204});

  Future<void> declineProposal(String id) => _call('DELETE', '/dive-proposals/$id', ok: {204});

  Future<SharedDive> fetchSharedDive(String entryId) async =>
      SharedDive.fromJson(await _call('GET', '/shared-dives/$entryId', auth: false) as Map<String, dynamic>);

  Future<List<DiveWithBuddy>> fetchDivesWith(String userId) async => [
    for (final d in await _call('GET', '/dive-buddies/$userId/dives') as List<dynamic>)
      DiveWithBuddy.fromJson(d as Map<String, dynamic>),
  ];
}

class DiveBuddiesException implements Exception {
  const DiveBuddiesException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  bool get isNotFound => statusCode == 404;

  @override
  String toString() => message;
}
