import 'dart:async';
import './BaseAd.dart';
import '../../config/AdsConfig.dart';
import '../common/utils/MathUtil.dart';
import '../../root/Root.dart';
import '../common/utils/device.dart';
import './admob/GoogleAdmob.dart';

class AdsManager {
  static bool _canShow = true;
  static BaseAd? _prevAd;
  static bool _inited = false;
  static bool _once = false;

  static BaseAd _instanceAd() {
    BaseAd? adIns;

    /// 1. 购买过或者网页版不出广告
    if (_dontShowAds()) {
      adIns = BaseAd();
    }

    /// 2. 兜底topon
    else {
      adIns = GoogleAdmob();
    }

    return adIns;
  }

  /// 影响加载速度 有待优化
  static void init() async {
    if (_once) return;

    _once = true;
    Future.delayed(Duration(milliseconds: AdsConfig.delayLoadTime), () {
      /// 1. 购买过或者网页版不出广告
      if (_dontShowAds()) {
        BaseAd.initSDK();
      }

      /// 2. 兜底topon
      else {
        GoogleAdmob.initSDK();
      }

      _inited = true;
    });
  }

  static bool _dontShowAds() {
    if (Device.isAndroid()) return false;
    return Device.isWeb() || Device.isMacOS() || Root.brought;
  }

  /// 拉取并显示广告 (debounce)
  static void loadAndShowAd(
      [String type = 'interstitial', String probKey = '']) {
    if (_dontShowAds()) return;
    if (!_canShow) return;
    if (!_inited) return;

    double prob = _getProbByDevice(probKey);
    if (!isShow(prob)) return;

    _setDebounceTimer();
    if (_prevAd != null) {
      _prevAd!.destroy();
      _prevAd = null;
    }

    BaseAd ad = _instanceAd();
    ad.loadAndShowAd(type);
    _prevAd = ad;
  }

  static bool isShow(double prob) {
    return MathUtil.random() <= prob;
  }

  static double _getProbByDevice(String key) {
    if (Device.isAndroid()) {
      return AdsConfig.android[key] ?? 1;
    } else {
      return AdsConfig.ios[key] ?? 1;
    }
  }

  static void _setDebounceTimer() {
    _canShow = false;
    Future.delayed(Duration(milliseconds: AdsConfig.intervalTime)).then((_) {
      _canShow = true;
    });
  }
}
