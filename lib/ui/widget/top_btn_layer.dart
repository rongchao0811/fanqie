import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zerker/zerker.dart';
import 'button/aw_icon_button.dart';
import '../../ads/AdsManager.dart';
import '../../config/AdsConfig.dart';

class TopBtnLayer extends StatefulWidget {
  const TopBtnLayer({
    Key? key,
  }) : super(key: key);

  @override
  _WidgetState createState() => _WidgetState();
}

class _WidgetState extends State<TopBtnLayer> {
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    ZKBus.on("ChangeTopLayerVisible", _changeTopLayerVisible);
  }

  void _changeTopLayerVisible(visible) {
    setState(() {
      _visible = visible;
    });
  }

  @override
  void dispose() {
    super.dispose();
    ZKBus.off("ChangeTopLayerVisible", _changeTopLayerVisible);
  }

  @override
  Widget build(BuildContext context) {
    double btnRadius = 10.h;
    double padding = 20.w;

    return SafeArea(
        child: Visibility(
      visible: _visible,
      child: Container(
          width: double.maxFinite,
          padding: EdgeInsets.all(padding),
          child: Stack(
            alignment: Alignment.topRight, // 未定位的子控件 在中间显示
            children: <Widget>[
              //////////////////////////////////////////////////////////////////
              /// 左上侧选择样式
              //////////////////////////////////////////////////////////////////

              //////////////////////////////////////////////////////////////////
              /// 顶部右侧几个按钮
              //////////////////////////////////////////////////////////////////
              Positioned(
                top: 0.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AwIconButton(
                        icon: FontAwesomeIcons.gear,
                        radius: btnRadius,
                        onPressed: () {
                          AdsManager.loadAndShowAd(
                              AdsConfig.interstitial, AdsConfig.SETTING_CLICK);
                          ZKBus.emit("JumpPage", 1);
                          Navigator.of(context).pushNamed('/settings');
                        }),
                  ],
                ),
              ),

              ////////////////////////////////////////////////////////////////
              /// 左下侧选择样式
              ////////////////////////////////////////////////////////////////
              Positioned(
                top: 0.w,
                left: 0.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AwIconButton(
                        icon: FontAwesomeIcons.palette,
                        radius: btnRadius,
                        onPressed: () {
                          AdsManager.loadAndShowAd(
                              AdsConfig.interstitial, AdsConfig.SETTING_CLICK);
                          Navigator.of(context).pushNamed('/theme_settings');
                        }),
                  ],
                ),
              ),
            ],
          )),
    ));
  }
}
