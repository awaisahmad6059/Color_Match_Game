import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setInt(String key, int value) async =>
      await _prefs.setInt(key, value);
  static int getInt(String key, int def) => _prefs.getInt(key) ?? def;
  static Future<void> setBool(String key, bool value) async =>
      await _prefs.setBool(key, value);
  static bool getBool(String key, bool def) => _prefs.getBool(key) ?? def;
  static Future<void> setString(String key, String value) async =>
      await _prefs.setString(key, value);
  static String getString(String key, String def) =>
      _prefs.getString(key) ?? def;
  static Future<void> setStringList(String key, List<String> value) async =>
      await _prefs.setStringList(key, value);
  static List<String> getStringList(String key) =>
      _prefs.getStringList(key) ?? [];
}
