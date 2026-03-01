class BaseAd {
  bool destroyed = false;

  String id = "";

  static initSDK() async {}
  void init() async {}

  void loadAndShowAd([String type = 'interstitial']) {}

  showAd() {}

  void destroy() {
    destroyed = true;
  }
}
