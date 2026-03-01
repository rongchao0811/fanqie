import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../BaseAd.dart';
import '../../../root/Root.dart';
import './AdmobInterstitialAd.dart';
import './AdmobRewardedAd.dart';
import './AdmobRewardedInterstitialAd.dart';

class GoogleAdmob extends BaseAd {
  BaseAd? _adInstance;

  static initSDK() async {
    await MobileAds.instance.initialize();
    if (Root.debug) {
      MobileAds.instance.updateRequestConfiguration(RequestConfiguration(
          testDeviceIds: ['d803fc3c1ecfaa30587d207b4db779bf']));
    }
  }

  @override
  void loadAndShowAd([String type = 'interstitial']) {
    if (type == "interstitial") {
      _adInstance = AdmobInterstitialAd();
    } else if (type == "rewarded") {
      _adInstance = AdmobRewardedAd();
    } else {
      _adInstance = AdmobRewardedInterstitialAd();
    }
    _adInstance!.init();
    _adInstance!.loadAndShowAd();
  }

  @override
  void destroy() {
    if (_adInstance != null) {
      _adInstance?.destroy();
    }
  }
}
