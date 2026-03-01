import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import './setting_page.dart';
import './me_page.dart';
import '../widget/PomodoroCounter.dart';
import '../widget/button/custom_buttons.dart';
import '../../ads/AdsManager.dart';
import '../../config/AdsConfig.dart';

class PomodoroTimer extends StatefulWidget {
  @override
  _PomodoroTimerState createState() => _PomodoroTimerState();
}

class _PomodoroTimerState extends State<PomodoroTimer>
    with TickerProviderStateMixin {
  int _seconds = 1500; // 25分钟
  bool _isActive = false;
  Timer? _timer;
  int _pomodoroCount = 0;
  late AnimationController _controller;
  late AnimationController _buttonController;
  late Animation<double> _buttonAnimation;
  late AnimationController _textController;
  late Animation<double> _textAnimation;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1500),
    );
    _buttonController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
    _buttonAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );
    _textController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    _textAnimation = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeInOut),
    );
  }

  void _loadSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _seconds = prefs.getInt('timerDuration') ?? 1500;
    });
  }

  void _startTimer() {
    _isActive = true;
    _buttonController.forward();
    _textController.forward();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
          _controller.value = 1 - (_seconds / 1500);
        } else {
          _pomodoroCount++;
          _resetTimer();
          _showCompletionDialog();
        }
      });
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
    _buttonController.reverse();
    _textController.reverse();
    setState(() {
      _isActive = false;
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    _buttonController.reverse();
    _textController.reverse();
    setState(() {
      _seconds = 1500;
      _isActive = false;
      _controller.reset();
      _pauseTimer();
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('番茄钟完成!'),
          content: Text('恭喜你完成了一个番茄钟周期!'),
          actions: <Widget>[
            TextButton(
              child: Text('继续'),
              onPressed: () {
                AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.TOMO_BTN);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          '番茄时钟',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.black26,
                offset: Offset(2.0, 2.0),
              ),
            ],
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.timer, color: Colors.white),
          onPressed: () {
            AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.TOMO_BTN);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SettingsPage()),
            ).then((_) => _loadSettings());
          },
          tooltip: '番茄钟设置',
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.TOMO_BTN);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MePage()),
              ).then((_) => _loadSettings());
            },
            tooltip: '项目设置',
          ),
        ],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orangeAccent, Colors.deepOrange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10.0,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 300,
                    height: 300,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.red, Colors.orange],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: CircularProgressIndicator(
                      value: _controller.value,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  FadeTransition(
                    opacity: _textAnimation,
                    child: Text(
                      _formatTime(_seconds),
                      style: const TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: "CQ_Mono",
                        shadows: [
                          Shadow(
                            blurRadius: 10.0,
                            color: Colors.black26,
                            offset: Offset(5.0, 5.0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              CustomButtons(
                  isActive: _isActive,
                  buttonAnimation: _buttonAnimation,
                  startTimer: _startTimer,
                  pauseTimer: _pauseTimer,
                  resetTimer: _resetTimer),
              SizedBox(height: 30),
              PomodoroCounter(pomodoroCount: _pomodoroCount),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _buttonController.dispose();
    _textController.dispose();
    super.dispose();
  }
}
