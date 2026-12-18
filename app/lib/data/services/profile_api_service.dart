import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/profile_api_model.dart';
import 'access_token_provider.dart';
import 'auth_required_exception.dart';
import 'error_codes.dart';
import 'multipart_upload.dart';

class ProfileApiService {
  ProfileApiService({required this.baseUrl, required this.getAccessToken, http.Client? client})
      : _client = client ?? http.Client();

  final String baseUrl;
  final AccessTokenProvider getAccessToken;
  final http.Client _client;

  Future<Map<String, String>> _authHeaders() async {
    final token = await getAccessToken();
    if (token == null) throw const AuthRequiredException();
    return {'Authorization': 'Bearer $token'};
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

  Future<ProfileApiModel> fetchProfile() async {
    final res = await _client.get(Uri.parse('$baseUrl/me'), headers: await _authHeaders());
    if (res.statusCode != 200) {
      throw Exception(_extractError(res.body) ?? 'fetchProfile failed: ${res.statusCode}');
    }
    return ProfileApiModel.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // Sign-in still required even though the response is a trimmed public projection — viewing another diver's profile is an in-app action, not open browsing.
  Future<ProfileApiModel> fetchPublicProfile(String userId) async {
    final res = await _client.get(Uri.parse('$baseUrl/users/$userId'), headers: await _authHeaders());
    if (res.statusCode != 200) {
      throw Exception(_extractError(res.body) ?? 'fetchPublicProfile failed: ${res.statusCode}');
    }
    return ProfileApiModel.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  Future<ProfileApiModel> updateProfile({
    String? displayName,
    String? avatarUrl,
    String? location,
    String? bio,
    int? diveCount,
    String? certificationLevel,
    String? certificationAgency,
    String? certificationNumber,
    String? languages,
    String? profileVisibility,
    String? logVisibility,
    String? linkName,
  }) async {
    final body = <String, dynamic>{
      if (displayName != null) 'displayName': displayName,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (location != null) 'location': location,
      if (bio != null) 'bio': bio,
      if (diveCount != null) 'diveCount': diveCount,
      if (certificationLevel != null) 'certificationLevel': certificationLevel,
      if (certificationAgency != null) 'certificationAgency': certificationAgency,
      if (certificationNumber != null) 'certificationNumber': certificationNumber,
      if (languages != null) 'languages': languages,
      if (profileVisibility != null) 'profileVisibility': profileVisibility,
      if (logVisibility != null) 'logVisibility': logVisibility,
      if (linkName != null) 'linkName': linkName,
    };
    final res = await _client.patch(
      Uri.parse('$baseUrl/me'),
      headers: {...await _authHeaders(), 'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    if (res.statusCode != 200) {
      throw Exception(_extractError(res.body) ?? 'updateProfile failed: ${res.statusCode}');
    }
    return ProfileApiModel.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  Future<ProfileApiModel> uploadAvatar(String filePath) async {
    final json = await uploadFile(Uri.parse('$baseUrl/me/avatar'), filePath: filePath, headers: await _authHeaders());
    return ProfileApiModel.fromJson(json);
  }

  Future<ProfileApiModel> removeAvatar() async {
    final res = await _client.delete(Uri.parse('$baseUrl/me/avatar'), headers: await _authHeaders());
    if (res.statusCode != 200) {
      throw Exception(_extractError(res.body) ?? 'removeAvatar failed: ${res.statusCode}');
    }
    return ProfileApiModel.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // Level card's single photo (users.certification_photo_url) — distinct from a specialty's own photo (SpecialtyApiService.uploadSpecialtyPhoto).
  Future<ProfileApiModel> uploadCertificationPhoto(String filePath) async {
    final json = await uploadFile(Uri.parse('$baseUrl/me/certification-photo'), filePath: filePath, headers: await _authHeaders());
    return ProfileApiModel.fromJson(json);
  }

  Future<void> blockUser(String userId) async {
    final res = await _client.post(Uri.parse('$baseUrl/users/$userId/block'), headers: await _authHeaders());
    if (res.statusCode != 204) {
      throw Exception(_extractError(res.body) ?? 'blockUser failed: ${res.statusCode}');
    }
  }

  Future<void> unblockUser(String userId) async {
    final res = await _client.delete(Uri.parse('$baseUrl/users/$userId/block'), headers: await _authHeaders());
    if (res.statusCode != 204) {
      throw Exception(_extractError(res.body) ?? 'unblockUser failed: ${res.statusCode}');
    }
  }

  Future<List<String>> fetchBlockedUserIds() async {
    final res = await _client.get(Uri.parse('$baseUrl/users/blocked'), headers: await _authHeaders());
    if (res.statusCode != 200) {
      throw Exception(_extractError(res.body) ?? 'fetchBlockedUserIds failed: ${res.statusCode}');
    }
    return (jsonDecode(res.body) as List<dynamic>).cast<String>();
  }
}
