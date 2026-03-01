import 'package:flutter/material.dart';

class PomodoroCounter extends StatelessWidget {
  final int pomodoroCount;

  const PomodoroCounter({Key? key, required this.pomodoroCount})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0), // 添加内边距
      decoration: BoxDecoration(
        color: Colors.orangeAccent.withOpacity(0.2), // 添加背景颜色
        borderRadius: BorderRadius.circular(15.0), // 添加圆角
        border: Border.all(
          color: Colors.orangeAccent, // 添加边框颜色
          width: 2.0, // 边框宽度
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26, // 阴影颜色
            blurRadius: 10.0, // 阴影模糊半径
            offset: Offset(5.0, 5.0), // 阴影偏移
          ),
        ],
      ),
      child: Text(
        '已完成番茄钟: $pomodoroCount',
        style: const TextStyle(
          fontSize: 24, // 增大字体
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 84, 20, 16),
          shadows: [
            Shadow(
              blurRadius: 10.0,
              color: Colors.black45, // 调整阴影颜色
              offset: Offset(3.0, 3.0), // 调整阴影偏移
            ),
          ],
        ),
      ),
    );
  }
}
