import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/cupertino.dart';
import '../tipsui.dart';

class VerificationCodeButton extends StatefulWidget {
  VerificationCodeButton({
    Key? key,
    required this.onPressed,
    required this.phoneNumber,
  }) : super(key: key);

  final String phoneNumber;
  final Function onPressed;

  VerificationCodeButtonState createState() => VerificationCodeButtonState();
}

class VerificationCodeButtonState extends State<VerificationCodeButton> {
  String _type = "button";
  String _text = "60s重试";

  int _retryCount = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
  }

  void _stopTimer() {
    if (_timer != null) _timer?.cancel();
  }

  void _startTimer() {
    _stopTimer();
    setState(() {
      _retryCount = 60;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        _retryCount--;
        if (_retryCount < 0) {
          _stopTimer();
          changeState("button");
        } else {
          setState(() {
            _text = "${_retryCount}s重试";
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  void changeState(String type) {
    setState(() {
      _type = type;
      if (type == "retry") {
        _startTimer();
      }
    });
  }

  // 正则表达式校验手机号码格式
  bool _isValidPhoneNumber(String value) {
    // 这里使用简单的正则表达式，你可以根据需要修改为更复杂的规则
    final regex = r'^[0-9]{11}$';
    return RegExp(regex).hasMatch(value);
  }

  @override
  Widget build(BuildContext context) {
    return _type == "button"
        ? CupertinoButton(
            onPressed: () {
              widget.onPressed();
            },
            child: const Text(
              '获取验证码',
              style: TextStyle(fontSize: 14),
            ),
          )
        : Text(
            _text,
            style: TextStyle(fontSize: 14),
          );
  }
}
