import 'package:zerker/zerker.dart';
import '../../root/root.dart';
import '../../utils/local_cache.dart';

class CoinManager {
  static void consumed(res) {
    Root.points = res["data"]["points"];
    LocalCache.setInt("points", Root.points);
    ZKBus.emit("BuyCoin");
  }
}
