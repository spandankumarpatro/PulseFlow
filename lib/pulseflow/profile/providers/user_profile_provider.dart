import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/storage/local_storage_service.dart';
import '../../../data/storage/user_profile_storage.dart';

import '../models/user_profile.dart';
import '../services/user_profile_service.dart';

final localStorageProvider =
    Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

final userProfileStorageProvider =
    Provider<UserProfileStorage>((ref) {
  return UserProfileStorage(
    ref.watch(localStorageProvider),
  );
});

final userProfileServiceProvider =
    Provider<UserProfileService>((ref) {
  return UserProfileService(
    ref.watch(userProfileStorageProvider),
  );
});

final userProfileProvider =
    FutureProvider<UserProfile>((ref) async {
  return ref.watch(
    userProfileServiceProvider,
  ).getProfile();
});