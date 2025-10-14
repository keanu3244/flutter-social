import 'dart:async';
import 'dart:collection';

typedef TimedTaskCallback = void Function(Duration interval);

abstract class TimerSchedulerListener {
  void handleTimedTask(Duration interval);
}

class TimerScheduler {
  TimerScheduler._();

  static final TimerScheduler shared = TimerScheduler._();

  static const int _kTimerIntervalMillis = 200;

  final Map<Duration, Set<TimerSchedulerListener>> _tasks =
      LinkedHashMap<Duration, Set<TimerSchedulerListener>>(
    equals: (a, b) => a == b,
    hashCode: (duration) => duration.inMilliseconds,
  );

  Timer? _timer;
  int _tick = 0;

  void start() {
    _timer ??= Timer.periodic(
      const Duration(milliseconds: _kTimerIntervalMillis),
      (_) => _scheduledExecute(),
    );
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _tick = 0;
  }

  void reset() {
    stop();
    start();
  }

  void add(TimerSchedulerListener listener, Duration interval) {
    if (interval <= Duration.zero) {
      return;
    }
    final set = _tasks.putIfAbsent(interval, () => <TimerSchedulerListener>{});
    set.add(listener);
    start();
  }

  void remove(TimerSchedulerListener listener) {
    for (final set in _tasks.values) {
      set.remove(listener);
    }
    _tasks.removeWhere((_, set) => set.isEmpty);
    _maybeStopTimer();
  }

  void removeAll() {
    _tasks.clear();
    _maybeStopTimer();
  }

  void _scheduledExecute() {
    _tick += 1;
    if (_tasks.isEmpty) {
      return;
    }
    final snapshot = Map<Duration, List<TimerSchedulerListener>>.fromEntries(
      _tasks.entries.map(
        (entry) => MapEntry(
          entry.key,
          List<TimerSchedulerListener>.from(entry.value),
        ),
      ),
    );
    snapshot.forEach((interval, listeners) {
      final threshold = interval.inMilliseconds;
      if (threshold <= 0) return;
      final base = _kTimerIntervalMillis;
      if (threshold % base != 0) {
        return;
      }
      final triggerEvery = threshold ~/ base;
      if (triggerEvery == 0) {
        return;
      }
      if (_tick % triggerEvery != 0) {
        return;
      }
      for (final listener in listeners) {
        listener.handleTimedTask(interval);
      }
    });
  }

  void _maybeStopTimer() {
    final hasListener = _tasks.values.any((set) => set.isNotEmpty);
    if (!hasListener) {
      stop();
    }
  }
}
