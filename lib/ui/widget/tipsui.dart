import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import '../../utils/device.dart';

class TipsUI {
  static var _progress;
  static bool _inited = false;

  static void initWithContext(context) {
    if (_inited) return;
    _inited = true;
    _progress = ProgressHUD.of(context);
  }

  static void showLoading() {
    _progress.show();
  }

  static void showLoadingWithTime(int time) {
    showLoading();
    dismiss(time);
  }

  static void showError(String failed) {
    _progress.showWithText(failed);
    dismiss(2000);
  }

  static void showSuccess(String succ) {
    _progress.showWithText(succ);
    dismiss(2000);
  }

  static void showWithTime(String text, [int time = 800]) {
    _progress.showWithText(text);
    dismiss(time);
  }

  static void dismiss([int delay = 0]) {
    Future.delayed(Duration(milliseconds: delay), () {
      if (_progress != null) _progress.dismiss();
    });
  }
}
