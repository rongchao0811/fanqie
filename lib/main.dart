import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import './config/app_config.dart';
import './utils/iap_manager.dart';
import './utils/storage_util.dart';
import 'generated/l10n.dart';
import './ui/page/home_page.dart';
import './ui/page/app_about_page.dart';
import './services/notif.dart';
import './utils/DataManager.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await NotificationHelper.init();
  IAPManager.init();
  StorageUtil.init();
  
  Future.delayed(const Duration(seconds: 5), () {
    batchPushNotifications();
  });

  runApp(MyApp());
}

Future<void> batchPushNotifications() async {
  // 加载UUID列表和数据
  List<String> uuidList = await DataManager.loadUuidList();
  List<Map<String, dynamic>> dataList = await DataManager.loadData(uuidList);

  // 取消所有现有的通知
  await NotificationHelper.cancelAllNotifications();

  // 遍历数据列表并设置新的通知
  for (var data in dataList) {
    final String platform = data['talkType'];
    final String account = data['receiveAccount'];
    final String content = data['talkContent'];
    final int talkTimeMilliseconds = int.parse(data['talkTime']);

    // 创建通知标题和内容
    final String title = '$platform $account';
    final String body = content;

    // 设置通知
    await NotificationHelper.scheduleNotification(
      talkTimeMilliseconds: talkTimeMilliseconds,
      title: title,
      body: body,
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.AppName,
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      darkTheme: ThemeData(),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        const Locale('en', ''),
        ...S.delegate.supportedLocales
      ],
      initialRoute: '/',
      routes: <String, WidgetBuilder>{
        '/': (BuildContext context) =>
            PomodoroTimer(),
        '/app_about': (BuildContext context) => AppAbout()
      },
      builder: (BuildContext context, Widget? child) {
        return ProgressHUD(child: child!);
      },
    );
  }
}
