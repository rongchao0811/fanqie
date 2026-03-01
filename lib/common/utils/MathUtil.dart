import 'package:uuid/uuid.dart';
import 'package:crypto/crypto.dart';
import 'dart:math';
import 'dart:convert';

class MathUtil {
  static const double pi = 3.14159267;
  static const double piHalf = pi / 2;
  static const double piDouble = pi * 2;
  static const double piOver180 = pi / 180;
  static const double p180OverPi = 180 / pi;
  static const double infinity = double.infinity;

  static final Random _random = Random();
  static final Uuid _uuid = Uuid();

  /// Generates an MD5 hash for the given input string
  static String generateMd5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  /// Generates a UUID v4
  static String getUuid() {
    return _uuid.v4();
  }

  /// Checks if a number is infinite
  static bool isInfinity(num value) {
    return value.isInfinite;
  }

  /// Generates a random number between min and max
  static double randomBetween(double min, double max, {bool isInt = false}) {
    var value = _random.nextDouble() * (max - min) + min;
    return isInt ? value.floor().toDouble() : value;
  }

  /// Generates a random number within a range around a center value
  static double randomFloating(double center, double range,
      {bool isInt = false}) {
    return randomBetween(center - range, center + range, isInt: isInt);
  }

  /// Generates a random number between 0 and the given value
  static double random([double max = 1.0]) {
    return _random.nextDouble() * max;
  }

  /// Calculates the modulo of two numbers
  static double mod(double a, double b) {
    return a % b;
  }

  /// Rounds down a number to a specified number of decimal places
  static double floor(double num, [int decimalPlaces = 4]) {
    var factor = pow(10, decimalPlaces);
    return (num * factor).floor() / factor;
  }

  /// Converts degrees to radians
  static double degreesToRadians(double degrees) {
    return degrees * piOver180;
  }

  /// Calculates the scale factor for responsive width
  static double getResponsiveWidth(
      double initialScale, double width, double appWidth) {
    return initialScale / (width / appWidth);
  }

  /// Returns the maximum of two numbers
  static double max(double a, double b) => max(a, b);

  /// Returns the minimum of two numbers
  static double min(double a, double b) => min(a, b);

  /// Returns the absolute value of a number
  static double abs(double a) => a.abs();
}
