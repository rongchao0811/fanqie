import 'package:in_app_purchase/in_app_purchase.dart';
import 'local_cache.dart';
import '../../config/app_config.dart';
import '../../utils/device.dart';
import '../root/root.dart';

class IAPManager {
  static String ProductId =
      Device.isMacOS() ? AppConfig.ProductId1 : AppConfig.ProductId1;

  static ProductDetails? productDetails;

  static void init() async {}

  static void setBought() {
    Root.brought = true;
  }

  static void store(String id) {
    LocalCache.setInt(id, 1);
  }
}
