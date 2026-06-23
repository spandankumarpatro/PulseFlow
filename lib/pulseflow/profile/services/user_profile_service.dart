import '../../../data/storage/user_profile_storage.dart';

import '../models/user_profile.dart';

class UserProfileService {
  final UserProfileStorage storage;

  UserProfileService(this.storage);

  Future<UserProfile> getProfile() async {
    final plays = await storage.getTotalPlays();
    final likes = await storage.getTotalLikes();
    final skips = await storage.getTotalSkips();

    return UserProfile(
      totalPlays: plays,
      totalLikes: likes,
      totalSkips: skips,
    );
  }
}