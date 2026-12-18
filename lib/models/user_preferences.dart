enum MyThemes { suika, reimu, marisa, yuyuko, kaguya }

enum NotificationSounds { baka, mukyu, pichuun, life_item, oku_alarm }

class UserPreferences {
  final MyThemes theme;
  final int pomodoroDuration;
  final int shortBreakDuration;
  final int longBreakDuration;
  final NotificationSounds notificationSound;

  const UserPreferences({
    this.theme = MyThemes.suika,
    this.pomodoroDuration = 25,
    this.longBreakDuration = 15,
    this.shortBreakDuration = 5,
    this.notificationSound = NotificationSounds.mukyu,
  });

  UserPreferences copyWith({
    MyThemes? theme,
    int? pomodoroDuration,
    int? longBreakDuration,
    int? shortBreakDuration,
    NotificationSounds? notificationSound,
  }) {
    return UserPreferences(
      theme: theme ?? this.theme,
      pomodoroDuration: pomodoroDuration ?? this.pomodoroDuration,
      shortBreakDuration: shortBreakDuration ?? this.shortBreakDuration,
      longBreakDuration: longBreakDuration ?? this.longBreakDuration,
      notificationSound: notificationSound ?? this.notificationSound,
    );
  }
}
