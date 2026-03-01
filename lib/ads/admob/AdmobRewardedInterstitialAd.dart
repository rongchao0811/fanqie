import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:zerker/zerker.dart';
import '../BaseAd.dart';
import '../../common/utils/device.dart';
import '../../../root/Root.dart';

String _androidUID = 'ca-app-pub-6512008707722630/2322190557';
String _iosUID = 'ca-app-pub-3683879358902364/7969650708';
String _testIosUID = 'ca-app-pub-3940256099942544/6978759866';
String _testAndroidUID = 'ca-app-pub-3940256099942544/5354046379';

class AdmobRewardedInterstitialAd extends BaseAd {
  String id = "unlock";
  RewardedInterstitialAd? _adInstance;

  @override
  void init() async {
    if (Root.debug) {
      _iosUID = _testIosUID;
      _androidUID = _testAndroidUID;
    }
  }

  @override
  void loadAndShowAd([String no = '']) {
    String uid = Device.isAndroid() ? _androidUID : _iosUID;
    final AdRequest request = AdRequest();
    RewardedInterstitialAd.load(
        adUnitId: uid,
        request: request,
        rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
          onAdLoaded: (RewardedInterstitialAd ad) {
            print('$ad 加载成功！');
            _adInstance = ad;
            _adInstance!.setImmersiveMode(true); //沉浸模式
            showAd();
          },
          onAdFailedToLoad: (LoadAdError error) {
            print('RewardedInterstitialAd 加载失败: $error.');
            destroy();
          },
        ));
  }

  @override
  showAd() {
    if (_adInstance == null) {
      print('警告：尝试在加载前显示插页式广告.');
      return;
    }

    _adInstance!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (RewardedInterstitialAd ad) =>
          print('当广告显示全屏内容时调用。'),
      onAdDismissedFullScreenContent: (RewardedInterstitialAd ad) {
        print('$ad 当广告关闭全屏​​内容时调用.');
        destroy();
      },
      onAdFailedToShowFullScreenContent:
          (RewardedInterstitialAd ad, AdError error) {
        print('$ad 当广告无法显示全屏内容时调用: $error');
        destroy();
      },
      onAdImpression: (ad) {
        print('$ad 当广告出现展示时调用。');
      },
    );

    _adInstance!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem rewardItem) {
      ZKBus.emit("RewardedAdsSuccess", id);
      print('发放激励！！！');
    });
  }

  @override
  void destroy() {
    if (destroyed) return;
    try {
      _adInstance?.dispose();
      _adInstance = null;
      destroyed = true;
    } catch (e) {
      _adInstance = null;
    }
  }
}
