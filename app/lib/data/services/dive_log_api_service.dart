import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/entities/dive_log_entry.dart';
import 'access_token_provider.dart';
import 'auth_required_exception.dart';
import 'error_codes.dart';
import 'multipart_upload.dart';

/// The server understood the request and said no; sending it again unchanged won't help.
class DiveLogRejectedException implements Exception {
  const DiveLogRejectedException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  bool get isNotFound => statusCode == 404;

  @override
  String toString() => message;
}

class DiveLogApiService {
  DiveLogApiService({required this.baseUrl, required this.getAccessToken, http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final AccessTokenProvider getAccessToken;
  final http.Client _client;

  // A boat's weak signal can hang a request for minutes; giving up early lets the retry take over.
  static const _timeout = Duration(seconds: 20);
  static const _uploadTimeout = Duration(seconds: 90);

  Future<Map<String, String>> _authHeaders() async {
    final token = await getAccessToken();
    if (token == null) throw const AuthRequiredException();
    return {'Authorization': 'Bearer $token'};
  }

  Exception _failure(String name, int status, String? message) {
    final text = message ?? '$name failed: $status';
    // An expired session, a timeout, "too many requests" and server trouble all pass; the rest are final.
    const temporary = {401, 408, 429};
    return status >= 400 && status < 500 && !temporary.contains(status)
        ? DiveLogRejectedException(status, text)
        : Exception(text);
  }

  // Server errors come back as {"error": "<code>"}; describeErrorCode maps it to a message or passes it through unchanged if unrecognized.
  String? _extractError(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic> && decoded['error'] is String) {
        return describeErrorCode(decoded['error'] as String);
      }
    } catch (_) {
      // fall through
    }
    return null;
  }

  DiveLogEntry _entry(String name, http.Response res, int expected) {
    if (res.statusCode != expected) throw _failure(name, res.statusCode, _extractError(res.body));
    return DiveLogEntry.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  Future<List<DiveLogEntry>> fetchEntries() async {
    final res = await _client.get(Uri.parse('$baseUrl/divelog'), headers: await _authHeaders()).timeout(_timeout);
    if (res.statusCode != 200) throw _failure('fetchEntries', res.statusCode, _extractError(res.body));
    final decoded = jsonDecode(res.body) as List<dynamic>;
    return decoded.map((e) => DiveLogEntry.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Safe to repeat: the entry brings its own id, and a second send updates the first.
  Future<DiveLogEntry> createEntry(DiveLogEntry entry, {bool withProfile = false}) async {
    final res = await _client
        .post(Uri.parse('$baseUrl/divelog'), headers: await _jsonHeaders(), body: _body(entry, withProfile))
        .timeout(_timeout);
    return _entry('createEntry', res, 201);
  }

  Future<DiveLogEntry> updateEntry(DiveLogEntry entry, {bool withProfile = false}) async {
    final res = await _client
        .put(Uri.parse('$baseUrl/divelog/${entry.id}'), headers: await _jsonHeaders(), body: _body(entry, withProfile))
        .timeout(_timeout);
    return _entry('updateEntry', res, 200);
  }

  Future<Map<String, String>> _jsonHeaders() async => {
    ...await _authHeaders(),
    'Content-Type': 'application/json',
  };

  // The computer's own data never changes on the phone, so it is sent only once, right after reading it.
  String _body(DiveLogEntry entry, bool withProfile) {
    final json = entry.toJson();
    if (!withProfile) json.remove('profileSamples');
    return jsonEncode(json);
  }

  Future<DiveLogEntry> uploadPhoto(String id, String filePath) async {
    final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/divelog/$id/photo'))
      ..headers.addAll(await _authHeaders())
      ..files.add(await http.MultipartFile.fromPath('file', filePath));
    final res = await _client.send(request).then(http.Response.fromStream).timeout(_uploadTimeout);
    return _entry('uploadPhoto', res, 200);
  }

  Future<DiveLogEntry> deletePhoto(String id) async {
    final res = await _client
        .delete(Uri.parse('$baseUrl/divelog/$id/photo'), headers: await _authHeaders())
        .timeout(_timeout);
    return _entry('deletePhoto', res, 200);
  }

  /// The computer's own bytes for this dive, kept on the server so it can be parsed again.
  Future<void> putOriginal(String id, {required String format, required int model, required List<int> bytes}) async {
    final uri = Uri.parse('$baseUrl/divelog/$id/original').replace(queryParameters: {'format': format, 'model': '$model'});
    final res = await _client
        .put(uri, headers: {...await _authHeaders(), 'Content-Type': 'application/octet-stream'}, body: bytes)
        .timeout(_uploadTimeout);
    if (res.statusCode != 204) throw _failure('putOriginal', res.statusCode, _extractError(res.body));
  }

  /// The backend sniffs the file's bytes to tell UDDF/CSV/Diving-Log-6 apart, so this just uploads whatever the diver picked without inspecting it.
  Future<DiveLogImportResult> importFile(String filePath) async {
    final body = await uploadFile(
      Uri.parse('$baseUrl/divelog/import'),
      filePath: filePath,
      headers: await _authHeaders(),
    );
    return DiveLogImportResult.fromJson(body);
  }

  /// Sent signed in or not, so a guest can say which computer they have.
  Future<void> requestComputer(String model) async {
    final token = await getAccessToken();
    final res = await _client
        .post(
          Uri.parse('$baseUrl/computer-requests'),
          headers: {'Content-Type': 'application/json', 'Authorization': ?(token == null ? null : 'Bearer $token')},
          body: jsonEncode({'model': model}),
        )
        .timeout(_timeout);
    if (res.statusCode != 204) throw _failure('requestComputer', res.statusCode, _extractError(res.body));
  }

  /// Countries, or the sites in [country], that several divers logged.
  Future<List<String>> fetchPlaces({String? country}) async {
    final uri = Uri.parse('$baseUrl/dive-places').replace(queryParameters: {'country': ?country});
    final res = await _client.get(uri).timeout(_timeout);
    if (res.statusCode != 200) throw _failure('fetchPlaces', res.statusCode, _extractError(res.body));
    return [for (final n in (jsonDecode(res.body) as Map<String, dynamic>)['names'] as List) n as String];
  }

  Future<void> deleteEntry(String id) async {
    final res = await _client
        .delete(Uri.parse('$baseUrl/divelog/$id'), headers: await _authHeaders())
        .timeout(_timeout);
    if (res.statusCode != 204) throw _failure('deleteEntry', res.statusCode, _extractError(res.body));
  }
}
