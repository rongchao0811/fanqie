import 'package:zerker/zerker.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../common/utils/device.dart';
import '../../root/Root.dart';

class AdsConfig {
  static const String bannerId = 'ca-app-pub-3683879358902364/3319997245';
}

class AdBanner extends StatefulWidget {
  final double delaySeconds;

  AdBanner({this.delaySeconds = 0.0});

  @override
  _AdBannerState createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  bool _showAd = false;
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    if (widget.delaySeconds > 0) {
      Future.delayed(
          Duration(milliseconds: (widget.delaySeconds * 1000).round()), () {
        if (mounted) {
          setState(() {
            _showAd = true;
          });
          loadAd();
        }
      });
    } else {
      _showAd = true;
      loadAd();
    }
    ZKBus.on("StoreSuccess", _handleStoreSuccess);
  }

  void _handleStoreSuccess() {
    setState(() {});
  }

  void loadAd() {
    _bannerAd = BannerAd(
      adUnitId: AdsConfig.bannerId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, err) {
          ad.dispose();
        },
      ),
    );

    if (!(Root.brought || Device.isWeb())) {
      _bannerAd!.load();
    }
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    ZKBus.off("StoreSuccess", _handleStoreSuccess);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Root.brought) {
      return const SizedBox();
    } else if (Device.isWeb()) {
      return Center(
        child: Container(
          width: 300,
          height: 50,
          color: Colors.red,
        ),
      );
    } else if (_showAd && _isLoaded) {
      return Center(
        child: SizedBox(
          width: _bannerAd!.size.width.toDouble(),
          height: _bannerAd!.size.height.toDouble(),
          child: AdWidget(ad: _bannerAd!),
        ),
      );
    } else {
      return const Center(
        child: SizedBox(width: 300, height: 50),
      );
    }
  }
}
