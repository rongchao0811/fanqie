import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeWidget extends StatelessWidget {
  final dynamic timestamp;

  TimeWidget({required this.timestamp});

  @override
  Widget build(BuildContext context) {
    // 将时间戳转换为 DateTime 对象
    DateTime dateTime;
    if (timestamp is int) {
      dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    } else if (timestamp is String) {
      dateTime = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
    } else {
      throw ArgumentError('Timestamp must be an int or a String');
    }

    // 格式化日期时间
    String formattedTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);

    return Text(
      formattedTime,
      style: TextStyle(
        color: Colors.grey[400],
        fontSize: 10, // 设置很小的字号
      ),
    );
  }
}