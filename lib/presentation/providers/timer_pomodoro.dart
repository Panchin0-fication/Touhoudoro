import 'dart:async';

import 'package:flutter/material.dart';
import 'package:touhoudoro/presentation/providers/preferences_provider.dart';
import 'package:touhoudoro/services/notification_service.dart';

class TimerPomodoro extends ChangeNotifier {
  final NotificationService notificationService;
  TimerPomodoro({required this.notificationService});
  Timer? _timer;

  int? _remainingSeconds;
  int _completedPomodoros = 0;

  bool _isActive = false;
  bool _isFresh = true;
  bool _isBreak = false; //If it isnt a break timer its a pomodoro timer
  bool _isLongBreak = false; //If isnt a long break is a short one

  bool get isActive => _isActive;
  bool get isFresh => _isFresh;
  bool get isBreak => _isBreak;

  DateTime? _later;
  PreferencesProvider preferencesProvider = PreferencesProvider();
  String get later => _later.toString();
  String get formatedTime {
    final totalSeconds =
        _remainingSeconds ??
        preferencesProvider.preferences.pomodoroDuration * 60;
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void updatePreferences(PreferencesProvider preferences) {
    //Update the actual timer/remaingSeconds but only if it isnt active and is fresh
    if (!_isActive && isFresh && !_isBreak) {
      _remainingSeconds = preferences.preferences.pomodoroDuration * 60;
    } else if (!_isActive && isFresh && _isBreak && _isLongBreak) {
      _remainingSeconds = preferences.preferences.longBreakDuration * 60;
    } else if (!_isActive && isFresh && _isBreak && !_isLongBreak) {
      _remainingSeconds = preferences.preferences.shortBreakDuration * 60;
    }
    notifyListeners();
  }

  void startPomodoro() async {
    _remainingSeconds ??= preferencesProvider.preferences.pomodoroDuration;
    _later = DateTime.now().add(Duration(seconds: _remainingSeconds as int));
    _isFresh = false;
    if (_isActive) return;
    _isActive = true;
    //To load the notification sound preference
    await preferencesProvider.loadPreferences();

    //Create notification
    notificationService.scheduleNotification(
      preferencesProvider.preferences.notificationSound.name,
      1,
      !isBreak ? 'Pomodoro Terminado' : 'Descanso terminado',
      !isBreak ? 'Sigue un descanso' : 'Continua con tu pomodoro',
      _later as DateTime,
    );

    notifyListeners();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (DateTime.now().isBefore(_later as DateTime)) {
        _remainingSeconds = _later!.difference(DateTime.now()).inSeconds + 1;
        notifyListeners();
      } else {
        stopPomodoro();
      }
    });
  }

  Future<void> stopPomodoro() async {
    await preferencesProvider.loadPreferences();
    _timer?.cancel();
    _timer = null;
    _isActive = false;
    //Set new timer
    _isFresh = true;
    if (!_isBreak) {
      _completedPomodoros++;
      if (_completedPomodoros == 4) {
        _isLongBreak = true;
        _completedPomodoros = 0;
        _remainingSeconds =
            preferencesProvider.preferences.longBreakDuration * 60;
      } else {
        _isLongBreak = false;
        _remainingSeconds =
            preferencesProvider.preferences.shortBreakDuration * 60;
      }
    } else {
      _remainingSeconds = preferencesProvider.preferences.pomodoroDuration * 60;
    }
    _later = DateTime.now().add(Duration(seconds: _remainingSeconds as int));
    _isBreak = !_isBreak;
    notifyListeners();
  }

  void pauseTimer() {
    _timer?.cancel();
    _timer = null;
    _isActive = false;
    notificationService.cancelScheduleNotification();
    notifyListeners();
  }
}
