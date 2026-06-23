import 'local_storage_service.dart';
import 'preference_keys.dart';

class UserProfileStorage {
  final LocalStorageService storage;

  UserProfileStorage(this.storage);

  Future<void> incrementPlayCount() async {
    final current =
        await storage.getInt(PreferenceKeys.totalPlays);

    await storage.setInt(
      PreferenceKeys.totalPlays,
      current + 1,
    );
  }

  Future<void> incrementLikeCount() async {
    final current =
        await storage.getInt(PreferenceKeys.totalLikes);

    await storage.setInt(
      PreferenceKeys.totalLikes,
      current + 1,
    );
  }

  Future<void> incrementSkipCount() async {
    final current =
        await storage.getInt(PreferenceKeys.totalSkips);

    await storage.setInt(
      PreferenceKeys.totalSkips,
      current + 1,
    );
  }

  Future<int> getTotalPlays() {
    return storage.getInt(
      PreferenceKeys.totalPlays,
    );
  }

  Future<int> getTotalLikes() {
    return storage.getInt(
      PreferenceKeys.totalLikes,
    );
  }

  Future<int> getTotalSkips() {
    return storage.getInt(
      PreferenceKeys.totalSkips,
    );
  }
}