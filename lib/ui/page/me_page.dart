import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zerker/zerker.dart';
import '../../utils/device_utils.dart';
import '../../utils/device.dart';
import '../../config/app_config.dart';
import '../../generated/l10n.dart';
import '../../ui/widget/alert.dart';
import '../../ui/widget/ios_iap.dart';

class MePage extends StatefulWidget {
  @override
  MePageState createState() => MePageState();
}

class MePageState extends State<MePage> {
  static const String _storeSuccessEvent = "StoreSuccess";
  static const String _buyingEvent = "Buying";
  static const String _restoreEvent = "Restore";

  @override
  void initState() {
    super.initState();
    ZKBus.on(_storeSuccessEvent, _handleStoreSuccess);
  }

  @override
  void dispose() {
    ZKBus.off(_storeSuccessEvent, _handleStoreSuccess);
    super.dispose();
  }

  void _handleStoreSuccess() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> menuItems = _buildMenuItems(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).settings_title),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 20),
        child: SafeArea(
          child: Stack(
            textDirection: TextDirection.rtl,
            fit: StackFit.loose,
            alignment: Alignment.center,
            children: <Widget>[
              _buildListView(menuItems),
              IosIapWigdet(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListView(List<Map<String, dynamic>> items) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (BuildContext context, int index) {
              return _buildListItem(context, items[index]);
            },
            childCount: items.length,
          ),
        ),
      ],
    );
  }

  Widget _buildListItem(BuildContext context, Map<String, dynamic> item) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(item['icon'], color: item['icon_color']),
            const SizedBox(width: 10),
            Text(
              item['title'],
              style: TextStyle(fontSize: DeviceUtils.get_size(context, 16, 18, 22)),
            ),
          ],
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () => _handleItemTap(context, item['key']),
      ),
    );
  }

  void _handleItemTap(BuildContext context, String type) {
    switch (type) {
      case "store":
        ZKBus.emit(_buyingEvent);
        break;
      case "restore":
        _showRestoreConfirmation(context);
        break;
      case "review":
        if (Platform.isIOS) {
          _launchURL(AppConfig.AppAppStoreUrl);
        }
        break;
      case "mail":
        _launchEmail();
        break;
      case "about":
        Navigator.of(context).pushNamed('/app_about');
        break;
    }
  }

  void _showRestoreConfirmation(BuildContext context) {
    showROKConfirm(
      title: S.of(context).iap_store_restore_title,
      messge: S.of(context).iap_store_restore_message,
      context: context,
      descTextAlign: TextAlign.center,
      onPressed: () => ZKBus.emit(_restoreEvent),
    );
  }

  void _launchEmail() {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: AppConfig.kEmail,
    );
    launchUrl(emailLaunchUri);
  }

  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  List<Map<String, dynamic>> _buildMenuItems(BuildContext context) {
    String item10 = Device.isMacOS()
        ? S.of(context).setting_page_item10_2
        : S.of(context).setting_page_item10;

    return [
      {
        'key': 'store',
        'title': item10,
        'icon': Icons.storage,
        'icon_color': Colors.deepOrangeAccent
      },
      {
        'key': 'restore',
        'title': S.of(context).setting_page_item11,
        'icon': Icons.store,
        'icon_color': Colors.cyan
      },
      {
        'key': 'review',
        'title': S.of(context).set_appstore_review,
        'icon': Icons.star,
        'icon_color': Colors.blue
      },
      {
        'key': 'mail',
        'title': S.of(context).set_email_connect,
        'icon': Icons.email,
        'icon_color': Colors.blueAccent
      },
      {
        'key': 'about',
        'title': S.of(context).tips_app_about,
        'icon': Icons.book,
        'icon_color': Colors.teal
      },
    ];
  }
}