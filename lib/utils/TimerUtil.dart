import 'dart:async';

typedef TimerUtilFunc();

class TimerUtil {
  static Timer? _timer;
  static List<TimerUtilFuncObj> _listeners = [];

  static void start() {
    if (_timer != null) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      for (int i = 0; i < _listeners.length; i++) {
        double interval = _listeners[i].interval;
        _listeners[i].time++;
        if (_listeners[i].time >= interval) {
          _listeners[i].func!();
          _listeners[i].time = 0;
        }
      }
    });
  }

  static void stop() {
    _timer?.cancel();
    _timer = null;
  }

  static void on(TimerUtilFunc func, [double interval = 1]) {
    TimerUtilFuncObj obj = TimerUtilFuncObj();
    obj.func = func;
    obj.interval = interval;
    _listeners.add(obj);
  }

  static void add(TimerUtilFunc func, [double interval = 1]) {
    on(func, interval);
  }

  static void addAndRunNow(TimerUtilFunc func, [double interval = 1]) {
    on(func, interval);
    func();
  }

  static void remove(TimerUtilFunc func) {
    _listeners.removeWhere((item) => item.func == func);
  }
}

class TimerUtilFuncObj {
  TimerUtilFunc? func;
  double interval = 1;
  double time = 0;
}
