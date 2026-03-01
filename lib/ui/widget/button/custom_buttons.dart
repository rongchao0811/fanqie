import 'package:flutter/material.dart';
import '../../../ads/AdsManager.dart';
import '../../../config/AdsConfig.dart';

class CustomButtons extends StatelessWidget {
  final bool isActive;
  final Animation<double> buttonAnimation;
  final VoidCallback startTimer;
  final VoidCallback pauseTimer;
  final VoidCallback resetTimer;

  const CustomButtons({
    Key? key,
    required this.isActive,
    required this.buttonAnimation,
    required this.startTimer,
    required this.pauseTimer,
    required this.resetTimer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        ScaleTransition(
          scale: buttonAnimation,
          child: ElevatedButton(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(isActive ? Icons.pause : Icons.play_arrow),
                const SizedBox(width: 8),
                Text(isActive ? '暂停' : '开始'),
              ],
            ),
            onPressed: () {
              AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.TOMO_BTN);
              if (isActive) {
                pauseTimer();
              } else {
                startTimer();
              }
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 15,
              shadowColor: Colors.black45,
              backgroundColor: isActive ? Colors.orange : Colors.green,
              foregroundColor: Colors.white,
              textStyle:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ).copyWith(
              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                (Set<MaterialState> states) {
                  if (states.contains(MaterialState.pressed)) {
                    return isActive ? Colors.orangeAccent : Colors.greenAccent;
                  }
                  return isActive ? Colors.orange : Colors.green;
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.refresh),
              SizedBox(width: 8),
              Text('重置'),
            ],
          ),
          onPressed: () {
            resetTimer();
            AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.TOMO_BTN);
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 15,
            shadowColor: Colors.black45,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            textStyle:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ).copyWith(
            backgroundColor: MaterialStateProperty.resolveWith<Color>(
              (Set<MaterialState> states) {
                if (states.contains(MaterialState.pressed)) {
                  return Colors.redAccent;
                }
                return Colors.red;
              },
            ),
          ),
        ),
      ],
    );
  }
}
