import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'user_profile_provider.dart';

final userAffinityProvider =
    FutureProvider<double>((ref) async {
  final profile = await ref.watch(
    userProfileProvider.future,
  );

  final plays = profile.totalPlays;
  final likes = profile.totalLikes;
  final skips = profile.totalSkips;

  if (plays == 0) {
    return 0;
  }

  return ((likes + 1) /
          (plays + skips + 1)) *
      100;
});