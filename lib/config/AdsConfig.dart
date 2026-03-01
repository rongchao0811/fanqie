class AdsConfig {
  // ignore: non_constant_identifier_names
  static String ADD_CLICK = "ADD_CLICK";
  static String SHOW_INFO = "SHOW_INFO";
  static String SHOW_DATE = "SHOW_DATE";
  static String CLOSE_INFO = "CLOSE_INFO";
  static String SETTING_CLICK = "SETTING_CLICK";
  static String ALL = "ALL";
  static String TOMO_BTN = "TOMO_BTN";
  static String DEL_INFO = "DEL_INFO";

  /// 安卓几率
  static Map<String, double> android = {
    "SHOW_INFO": 0.2,
    "SHOW_DATE": 0.3,
    "CLOSE_INFO": 0.3,
    "SETTING_CLICK": 0.3,
    "ADD_CLICK": 0.1,
    "TOMO_BTN": 0.1,
    "DEL_INFO": 1,
    "ALL": 1.0,
  };

  /// IOS几率
  static Map<String, double> ios = {
    "SHOW_INFO": 0.3,
    "SHOW_DATE": 0.4,
    "CLOSE_INFO": 0.8,
    "SETTING_CLICK": 0.9,
    "ADD_CLICK": 0.8,
    "TOMO_BTN": 0.9,
    "DEL_INFO": 0.8,
    "ALL": 1.0
  };

  /// 两个广告之间间隔时间
  static int intervalTime = 300;

  /// 广告sdk加载时间
  static int delayLoadTime = 600;

  /// key
  static String interstitial = "interstitial";
  static String rewarded = "rewarded";
  static String random = "random";
  static String rewardedInterstitial = "rewardedInterstitial";
}
