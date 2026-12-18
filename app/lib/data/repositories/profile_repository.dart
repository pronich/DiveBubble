import '../../domain/entities/profile.dart';
import '../mappers/profile_api_mapper.dart';
import '../models/profile_api_model.dart';
import '../services/local_store.dart';
import '../services/profile_api_service.dart';

class ProfileRepository {
  ProfileRepository({required ProfileApiService service, LocalStore? store}) : _service = service, _store = store;

  final ProfileApiService _service;
  final LocalStore? _store;

  Future<Profile> getProfile() async => _remember(await _service.fetchProfile());

  /// The last profile seen on this phone, for opening the app without a connection.
  Future<Profile?> cachedProfile(String userId) async {
    final json = await _store?.read('profile-$userId');
    return json == null ? null : ProfileApiModel.fromJson(json).toDomain();
  }

  Future<void> forgetCached(String userId) async => _store?.delete('profile-$userId');

  Future<Profile> _remember(ProfileApiModel model) async {
    await _store?.write('profile-${model.id}', model.toJson());
    return model.toDomain();
  }

  Future<Profile> getPublicProfile(String userId) async {
    final apiModel = await _service.fetchPublicProfile(userId);
    return apiModel.toDomain();
  }

  Future<Profile> updateProfile({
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
    final apiModel = await _service.updateProfile(
      displayName: displayName,
      avatarUrl: avatarUrl,
      location: location,
      bio: bio,
      diveCount: diveCount,
      certificationLevel: certificationLevel,
      certificationAgency: certificationAgency,
      certificationNumber: certificationNumber,
      languages: languages,
      profileVisibility: profileVisibility,
      logVisibility: logVisibility,
      linkName: linkName,
    );
    return _remember(apiModel);
  }

  Future<Profile> uploadAvatar(String filePath) async {
    final apiModel = await _service.uploadAvatar(filePath);
    return _remember(apiModel);
  }

  Future<Profile> removeAvatar() async {
    final apiModel = await _service.removeAvatar();
    return _remember(apiModel);
  }

  Future<Profile> uploadCertificationPhoto(String filePath) async {
    final apiModel = await _service.uploadCertificationPhoto(filePath);
    return _remember(apiModel);
  }

  Future<void> blockUser(String userId) => _service.blockUser(userId);

  Future<void> unblockUser(String userId) => _service.unblockUser(userId);

  Future<List<String>> getBlockedUserIds() => _service.fetchBlockedUserIds();
}
