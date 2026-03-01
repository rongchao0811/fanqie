import 'package:shared_preferences/shared_preferences.dart';

class StorageUtil {
  static SharedPreferences? _prefs;

  static init() async {
    _prefs = await SharedPreferences.getInstance();
    return _prefs;
  }

  static String? getString(String key) {
    if (_prefs == null) return null;
    return _prefs!.getString(key);
  }

  static void setString(String key, String val) {
    if (_prefs == null) return;
    _prefs!.setString(key, val);
  }

  static bool getBool(String key, [bool defaults = true]) {
    if (_prefs == null) return defaults;
    if (_prefs!.getBool(key) == null) return defaults;
    return _prefs!.getBool(key)!;
  }

  static void setBool(String key, bool val) {
    if (_prefs == null) return;
    _prefs!.setBool(key, val);
  }

  static int getInt(String key, [int defaults = 0]) {
    if (_prefs == null) return defaults;
    if (_prefs!.getInt(key) == null) return defaults;
    return _prefs!.getInt(key)!;
  }

  static void setInt(String key, int val) {
    if (_prefs == null) return;
    _prefs!.setInt(key, val);
  }

  static SharedPreferences? getInstance() {
    return _prefs;
  }
}
