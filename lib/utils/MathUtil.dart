import 'package:uuid/uuid.dart';
import 'package:crypto/crypto.dart';
import "dart:math";
import 'dart:convert';

const uuid = Uuid();

class MathUtil {
  // ignore: non_constant_identifier_names
  static const double PI = 3.14159267;
  static const double PI_2 = PI / 2;
  static const double PIx2 = PI * 2;
  static const double PI_180 = PI / 180;
  static const double N180_PI = 180 / PI;
  static const double Infinity = -999;

  static final Random _random = Random();

  static String generateMd5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  static String getUuid() {
    return uuid.v4();
  }

  static isInfinity(num) {
    return num == MathUtil.Infinity || num == double.infinity;
  }

  static randomAToB(min, max, [bool isInt = false]) {
    var val = MathUtil._random.nextDouble() * (max - min) + min;
    return isInt ? floor(val) : val;
  }

  static randomFloating(center, f, [bool isInt = false]) {
    return MathUtil.randomAToB(center - f, center + f, isInt);
  }

  static double random([double val = 1.0]) {
    return _random.nextDouble() * val;
  }

  static double mod(double a, double b) {
    return a % b;
  }

  static randomZone(display) {}

  static floor(double num, [int k = 4]) {
    var digits = pow(10, k);
    return (num * digits).floor() / digits;
  }

  static degreeTransform(a) {
    return (a * PI) / 180;
  }

  static getRWidth(double initScale, double width, double appWidth) {
    double scale = 1;
    scale = initScale / (width / appWidth);
    return scale;
  }

  static double max(double a, double b) {
    return a >= b ? a : b;
  }

  static double min(double a, double b) {
    return a <= b ? a : b;
  }

  static double abs(double a) {
    return a >= 0 ? a : -a;
  }
}
