import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class Device {
  static bool isWeb() {
    bool result = false;
    if (kIsWeb) {
      result = true;
    } else {
      result = false;
    }
    return result;
  }

  static bool isAndroid() {
    if (isWeb()) return false;
    return Platform.isAndroid;
  }

  static bool isIos() {
    if (isWeb()) return false;
    return Platform.isIOS;
  }

  static bool isMacOS() {
    if (isWeb()) return false;
    return Platform.isMacOS;
  }

  static bool noFitDevice() {
    return false;
  }

  static bool isAllDevice() {
    return true;
  }

  static bool inChina() {
    String localName = Platform.localeName.toString();
    localName = localName.toLowerCase();

    // zh-CN
    String languageCode = localName.split('_')[0];
    String countryCode = localName.split('_')[1];
    return languageCode == "zh" || countryCode == "cn";
  }

  static bool? _ispad;
  static Future<bool> isIPad() async {
    if (!isIos()) return false;
    if (_ispad != null) return _ispad!;

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    String infoName = iosInfo.name;
    if (infoName.toLowerCase().contains("ipad")) {
      _ispad = true;
    } else {
      _ispad = false;
    }

    return _ispad!;
  }
}
