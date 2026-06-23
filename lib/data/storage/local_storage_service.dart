import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  Future<void> setInt(
    String key,
    int value,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }

  Future<int> getInt(
    String key,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt(key) ?? 0;
  }

  Future<void> setString(
    String key,
    String value,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(key, value);
  }

  Future<String?> getString(
    String key,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(key);
  }
}