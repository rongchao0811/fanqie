import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/math_util.dart';

class Root {
  /// 发布相关的
  static bool debug = false;
  static String id = MathUtil.getUuid();

  /// 开发根配置部分
  static bool supportSound = true;
  static bool supportAds = true;

  /// 初始化屏幕选项
  static double width = 0;
  static double height = 0;
  static bool _screenInited = false;
  static bool isLarge() {
    return width > 800;
  }

  static void initScreen(BuildContext context) {
    if (!_screenInited) {
      ScreenUtil.init(context,
          designSize: const Size(768, 1024));
    }

    _screenInited = true;
    width = ScreenUtil().screenWidth;
    height = ScreenUtil().screenHeight;
  }

  /// 设置
  static bool brought = false;
  static bool login = false;
  static String token = "";
  static String mobile = "";
  static String userId = "";
  static String nickName = "";
  static String expiredTime = "2020";
  static int points = 0;
  static int czId = 1;

  static void log() {
    print("id:$id login:$login token:$token");
  }
}
