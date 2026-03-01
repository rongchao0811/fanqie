// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `倒计时`
  String get countdown {
    return Intl.message(
      '倒计时',
      name: 'countdown',
      desc: '',
      args: [],
    );
  }

  /// `定任务`
  String get tasks {
    return Intl.message(
      '定任务',
      name: 'tasks',
      desc: '',
      args: [],
    );
  }

  /// `关于我`
  String get about_me {
    return Intl.message(
      '关于我',
      name: 'about_me',
      desc: '',
      args: [],
    );
  }

  /// `时`
  String get hours {
    return Intl.message(
      '时',
      name: 'hours',
      desc: '',
      args: [],
    );
  }

  /// `分`
  String get minutes {
    return Intl.message(
      '分',
      name: 'minutes',
      desc: '',
      args: [],
    );
  }

  /// `天`
  String get days {
    return Intl.message(
      '天',
      name: 'days',
      desc: '',
      args: [],
    );
  }

  /// `休息时间..`
  String get break_time {
    return Intl.message(
      '休息时间..',
      name: 'break_time',
      desc: '',
      args: [],
    );
  }

  /// `学习中..`
  String get learn_time {
    return Intl.message(
      '学习中..',
      name: 'learn_time',
      desc: '',
      args: [],
    );
  }

  /// `没有开始`
  String get pomodoro_time {
    return Intl.message(
      '没有开始',
      name: 'pomodoro_time',
      desc: '',
      args: [],
    );
  }

  /// `结束`
  String get give_up_button {
    return Intl.message(
      '结束',
      name: 'give_up_button',
      desc: '',
      args: [],
    );
  }

  /// `开始`
  String get start_button {
    return Intl.message(
      '开始',
      name: 'start_button',
      desc: '',
      args: [],
    );
  }

  /// `暂停`
  String get pause_button {
    return Intl.message(
      '暂停',
      name: 'pause_button',
      desc: '',
      args: [],
    );
  }

  /// `继续`
  String get continue_button {
    return Intl.message(
      '继续',
      name: 'continue_button',
      desc: '',
      args: [],
    );
  }

  /// `设置`
  String get settings_button {
    return Intl.message(
      '设置',
      name: 'settings_button',
      desc: '',
      args: [],
    );
  }

  /// `番钟设置`
  String get clock_settings {
    return Intl.message(
      '番钟设置',
      name: 'clock_settings',
      desc: '',
      args: [],
    );
  }

  /// `配色设置`
  String get theme_settings {
    return Intl.message(
      '配色设置',
      name: 'theme_settings',
      desc: '',
      args: [],
    );
  }

  /// `显示日期`
  String get show_date {
    return Intl.message(
      '显示日期',
      name: 'show_date',
      desc: '',
      args: [],
    );
  }

  /// `显示上下午`
  String get show_pm {
    return Intl.message(
      '显示上下午',
      name: 'show_pm',
      desc: '',
      args: [],
    );
  }

  /// `时钟大小`
  String get clock_size {
    return Intl.message(
      '时钟大小',
      name: 'clock_size',
      desc: '',
      args: [],
    );
  }

  /// `开`
  String get switch_on {
    return Intl.message(
      '开',
      name: 'switch_on',
      desc: '',
      args: [],
    );
  }

  /// `关`
  String get switch_off {
    return Intl.message(
      '关',
      name: 'switch_off',
      desc: '',
      args: [],
    );
  }

  /// `否`
  String get tips_no {
    return Intl.message(
      '否',
      name: 'tips_no',
      desc: '',
      args: [],
    );
  }

  /// `是`
  String get tips_yes {
    return Intl.message(
      '是',
      name: 'tips_yes',
      desc: '',
      args: [],
    );
  }

  /// `修改`
  String get tips_modify {
    return Intl.message(
      '修改',
      name: 'tips_modify',
      desc: '',
      args: [],
    );
  }

  /// `删除`
  String get tips_delete {
    return Intl.message(
      '删除',
      name: 'tips_delete',
      desc: '',
      args: [],
    );
  }

  /// `无`
  String get tips_empty {
    return Intl.message(
      '无',
      name: 'tips_empty',
      desc: '',
      args: [],
    );
  }

  /// `应用内评分`
  String get set_app_review {
    return Intl.message(
      '应用内评分',
      name: 'set_app_review',
      desc: '',
      args: [],
    );
  }

  /// `给我评分`
  String get set_appstore_review {
    return Intl.message(
      '给我评分',
      name: 'set_appstore_review',
      desc: '',
      args: [],
    );
  }

  /// `分享给好友`
  String get set_share_friend {
    return Intl.message(
      '分享给好友',
      name: 'set_share_friend',
      desc: '',
      args: [],
    );
  }

  /// `反馈和建议`
  String get set_feedback {
    return Intl.message(
      '反馈和建议',
      name: 'set_feedback',
      desc: '',
      args: [],
    );
  }

  /// `邮件联系`
  String get set_email_connect {
    return Intl.message(
      '邮件联系',
      name: 'set_email_connect',
      desc: '',
      args: [],
    );
  }

  /// `隐私条款`
  String get set_privacy_policy {
    return Intl.message(
      '隐私条款',
      name: 'set_privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `更多关注`
  String get set_focus {
    return Intl.message(
      '更多关注',
      name: 'set_focus',
      desc: '',
      args: [],
    );
  }

  /// `更多推荐`
  String get set_recommend {
    return Intl.message(
      '更多推荐',
      name: 'set_recommend',
      desc: '',
      args: [],
    );
  }

  /// `设置页面`
  String get settings_title {
    return Intl.message(
      '设置页面',
      name: 'settings_title',
      desc: '',
      args: [],
    );
  }

  /// `购买失败！`
  String get iap_store_failed {
    return Intl.message(
      '购买失败！',
      name: 'iap_store_failed',
      desc: '',
      args: [],
    );
  }

  /// `购买成功！`
  String get iap_store_success {
    return Intl.message(
      '购买成功！',
      name: 'iap_store_success',
      desc: '',
      args: [],
    );
  }

  /// `取消购买！`
  String get iap_store_cancel {
    return Intl.message(
      '取消购买！',
      name: 'iap_store_cancel',
      desc: '',
      args: [],
    );
  }

  /// `恢复购买`
  String get iap_store_restore_title {
    return Intl.message(
      '恢复购买',
      name: 'iap_store_restore_title',
      desc: '',
      args: [],
    );
  }

  /// `已经购买过，请求恢复。`
  String get iap_store_restore_message {
    return Intl.message(
      '已经购买过，请求恢复。',
      name: 'iap_store_restore_message',
      desc: '',
      args: [],
    );
  }

  /// `永久去广告`
  String get setting_page_item10 {
    return Intl.message(
      '永久去广告',
      name: 'setting_page_item10',
      desc: '',
      args: [],
    );
  }

  /// `永久去广告`
  String get setting_page_item10_2 {
    return Intl.message(
      '永久去广告',
      name: 'setting_page_item10_2',
      desc: '',
      args: [],
    );
  }

  /// `恢复购买`
  String get setting_page_item11 {
    return Intl.message(
      '恢复购买',
      name: 'setting_page_item11',
      desc: '',
      args: [],
    );
  }

  /// `时钟样式`
  String get theme_t1 {
    return Intl.message(
      '时钟样式',
      name: 'theme_t1',
      desc: '',
      args: [],
    );
  }

  /// `背景色`
  String get theme_t2 {
    return Intl.message(
      '背景色',
      name: 'theme_t2',
      desc: '',
      args: [],
    );
  }

  /// `大圆角`
  String get clockround {
    return Intl.message(
      '大圆角',
      name: 'clockround',
      desc: '',
      args: [],
    );
  }

  /// `飞鸽传话`
  String get page01_title {
    return Intl.message(
      '飞鸽传话',
      name: 'page01_title',
      desc: '',
      args: [],
    );
  }

  /// `轻时钟`
  String get page02_title {
    return Intl.message(
      '轻时钟',
      name: 'page02_title',
      desc: '',
      args: [],
    );
  }

  /// `绘图板`
  String get page03_title {
    return Intl.message(
      '绘图板',
      name: 'page03_title',
      desc: '',
      args: [],
    );
  }

  /// `关于我`
  String get page04_title {
    return Intl.message(
      '关于我',
      name: 'page04_title',
      desc: '',
      args: [],
    );
  }

  /// `清空`
  String get clean_painting {
    return Intl.message(
      '清空',
      name: 'clean_painting',
      desc: '',
      args: [],
    );
  }

  /// `关于应用`
  String get tips_app_about {
    return Intl.message(
      '关于应用',
      name: 'tips_app_about',
      desc: '',
      args: [],
    );
  }

  /// `退出账号`
  String get logout {
    return Intl.message(
      '退出账号',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `小工具集是一个多功能应用程序，它包含了计算机、时钟、绘图板等各种实用的工具。小工具集可以帮助用户在日常生活中更方便地完成各种任务。\n\n首先，让我们来看一下其中的计算机工具。计算机工具提供了一个简单易用的计算器界面，可以进行基本的数学运算，如加减乘除，还可以进行高级运算，如三角函数、指数和对数运算等。此外，它还提供了单位转换功能，可以将不同的单位在不同的度量系统之间进行转换，例如长度、重量、时间等。\n\n另一个非常有用的工具是时钟。时钟工具提供了一个精确的时间显示，并且可以设定闹钟功能。用户可以根据自己的需求设置多个闹钟，在指定的时间触发提醒功能，这对于及时完成任务或者不错过重要的约会非常有帮助。\n\n绘图板是这个工具集中的另一个强大工具。它提供了一个简单但功能强大的绘图环境，用户可以在上面绘制各种形状、线条和图案。绘图板支持多种绘图工具，例如画笔、橡皮擦、形状绘制工具等，还可以选择不同的颜色和线条粗细。用户可以通过绘图板来进行创意绘画、图表制作、草图设计等各种创作活动。`
  String get tips_app_desc {
    return Intl.message(
      '小工具集是一个多功能应用程序，它包含了计算机、时钟、绘图板等各种实用的工具。小工具集可以帮助用户在日常生活中更方便地完成各种任务。\n\n首先，让我们来看一下其中的计算机工具。计算机工具提供了一个简单易用的计算器界面，可以进行基本的数学运算，如加减乘除，还可以进行高级运算，如三角函数、指数和对数运算等。此外，它还提供了单位转换功能，可以将不同的单位在不同的度量系统之间进行转换，例如长度、重量、时间等。\n\n另一个非常有用的工具是时钟。时钟工具提供了一个精确的时间显示，并且可以设定闹钟功能。用户可以根据自己的需求设置多个闹钟，在指定的时间触发提醒功能，这对于及时完成任务或者不错过重要的约会非常有帮助。\n\n绘图板是这个工具集中的另一个强大工具。它提供了一个简单但功能强大的绘图环境，用户可以在上面绘制各种形状、线条和图案。绘图板支持多种绘图工具，例如画笔、橡皮擦、形状绘制工具等，还可以选择不同的颜色和线条粗细。用户可以通过绘图板来进行创意绘画、图表制作、草图设计等各种创作活动。',
      name: 'tips_app_desc',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
