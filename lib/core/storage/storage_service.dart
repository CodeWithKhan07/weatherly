import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService._(this._prefs);

  final SharedPreferences _prefs;

  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService._(prefs);
  }

  // --- Write ---

  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  Future<void> setInt(String key, int value) => _prefs.setInt(key, value);

  Future<void> setDouble(String key, double value) =>
      _prefs.setDouble(key, value);

  Future<void> setBool(String key, bool value) => _prefs.setBool(key, value);

  // --- Read ---

  String? getString(String key) => _prefs.getString(key);

  int? getInt(String key) => _prefs.getInt(key);

  double? getDouble(String key) => _prefs.getDouble(key);

  bool? getBool(String key) => _prefs.getBool(key);

  // --- Read with fallback ---

  String getStringOrDefault(String key, String defaultValue) =>
      _prefs.getString(key) ?? defaultValue;

  int getIntOrDefault(String key, int defaultValue) =>
      _prefs.getInt(key) ?? defaultValue;

  double getDoubleOrDefault(String key, double defaultValue) =>
      _prefs.getDouble(key) ?? defaultValue;

  bool getBoolOrDefault(String key, bool defaultValue) =>
      _prefs.getBool(key) ?? defaultValue;

  // --- Delete ---

  Future<void> remove(String key) => _prefs.remove(key);

  Future<void> clearAll() => _prefs.clear();

  // --- Existence check ---

  bool hasKey(String key) => _prefs.containsKey(key);
}
