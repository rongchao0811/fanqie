import '../root/root.dart';
import 'package:crypto/crypto.dart';

class Signature {
  static String sign() {
    String input = "userId=${Root.userId}&czId=${Root.czId + 1}";
    return md5.convert(input.codeUnits).toString();
  }
}
