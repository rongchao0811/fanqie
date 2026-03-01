import './storage_util.dart';

class _CacheVal {
  String key = "";
  String type = "bool";
  dynamic val;
}

class Params {
  static Map<String, _CacheVal> _map = {};

  static getValByCache(String key, dynamic defaultValue) {
    return getVal(key, defaultValue, true);
  }

  static getBoolByCache(String key, dynamic defaultValue) {
    return StorageUtil.getBool(key, defaultValue);
  }

  static getStringByCache(String key, String defaultValue) {
    return StorageUtil.getString(key) ?? defaultValue;
  }

  static setValByCache(String key, dynamic val) {
    return setVal(key, val, true);
  }

  static getVal(String key, dynamic defaultValue, [bool useCache = false]) {
    if (useCache) {
      if (_map[key]!.type == "String") {
        return StorageUtil.getString(key);
      } else {
        return StorageUtil.getBool(key, defaultValue);
      }
    } else {
      if (_map.containsKey(key)) {
        return _map[key]!.val;
      } else {
        return defaultValue;
      }
    }
  }

  static setVal(String key, dynamic val, [bool useCache = false]) {
    _CacheVal ca = _CacheVal();
    ca.key = key;
    ca.type = val.runtimeType.toString();
    ca.val = val;
    _map[key] = ca;

    if (useCache) {
      if (ca.type == "String") {
        StorageUtil.setString(key, val);
      } else {
        StorageUtil.setBool(key, val);
      }
    }
  }
}
