import 'package:flutter/material.dart';
import '../../generated/l10n.dart';

class AppAbout extends StatefulWidget {
  @override
  _AppAboutState createState() => _AppAboutState();
}

class _AppAboutState extends State<AppAbout> {
  String version = '1.1.0';

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).tips_app_about),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              
              Text(
                "番茄时钟APP",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "版本 $version",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "本APP是一款帮助用户提高工作效率的番茄时钟工具。\n\n"
                "主要功能：\n"
                "1. 番茄工作法：25分钟专注工作，5分钟休息，帮助您保持高效。\n"
                "2. 任务管理：轻松添加、编辑和删除任务，合理安排工作时间。\n"
                "3. 数据统计：记录您的工作时长和完成的任务，帮助您了解自己的工作效率。\n"
                "4. 自定义设置：根据个人需求调整工作和休息时间。\n\n"
                "无论是工作还是学习，番茄时钟APP都能帮助您更好地管理时间，提高效率。\n\n"
                "我们致力于为用户提供一个简单、高效的时间管理工具。如果您有任何建议或反馈，欢迎随时与我们联系。",
                style: const TextStyle(color: Colors.black87, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}