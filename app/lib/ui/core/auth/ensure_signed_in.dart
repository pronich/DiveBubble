import 'package:flutter/material.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/push_repository.dart';
import '../../features/onboarding/views/login_sheet.dart';

/// Returns the current user's id on success (already signed in, or just completed sign-in), or null if they dismissed the [LoginSheet] prompt.
Future<String?> ensureSignedIn(
  BuildContext context,
  AuthRepository authRepository,
  ProfileRepository profileRepository,
  PushRepository pushRepository, {
  String? reason,
}) async {
  final existing = await authRepository.getValidAccessToken();
  if (existing != null) {
    return authRepository.currentUserId();
  }
  // Still signed in, only without a connection to renew the session; a truly ended session has no stored user.
  final storedUserId = await authRepository.currentUserId();
  if (storedUserId != null) return storedUserId;

  if (!context.mounted) return null;
  final signedIn = await LoginSheet.show(
    context,
    authRepository: authRepository,
    profileRepository: profileRepository,
    pushRepository: pushRepository,
    reason: reason,
  );
  if (!signedIn) return null;
  return authRepository.currentUserId();
}
