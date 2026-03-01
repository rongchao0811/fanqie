import 'package:shared_preferences/shared_preferences.dart';

class LocalCache {
  static Future<bool> setInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    bool status = await prefs.setInt(key, value);
    return status;
  }

  static Future<bool> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    bool status = await prefs.setBool(key, value);
    return status;
  }

  static Future<bool> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    bool status = await prefs.setString(key, value);
    return status;
  }

  static Future<int> getInt(String key, [int base = 0]) async {
    final prefs = await SharedPreferences.getInstance();
    int result = prefs.getInt(key) ?? base;
    return result;
  }

  static Future<bool> getBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    bool result = prefs.getBool(key) ?? false;
    return result;
  }

  static Future<String> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    String result = prefs.getString(key) ?? "";
    return result;
  }
}
