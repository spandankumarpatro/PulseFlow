import '../profile/models/user_profile.dart';

class RecommendationEngine {
  double calculateUserAffinity(
    UserProfile profile,
  ) {
    if (profile.totalPlays == 0) {
      return 0;
    }

    final engagementScore =
        (profile.totalLikes + 1) /
        (profile.totalPlays + profile.totalSkips + 1);

    return engagementScore * 100;
  }
}