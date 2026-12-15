enum MyThemes { suika, reimu, marisa, yuyuko, kaguya }

class UserPreferences {
  final MyThemes theme;
  final int pomodoroDuration;
  final int shortBreakDuration;
  final int longBreakDuration;

  const UserPreferences({
    this.theme = MyThemes.suika,
    this.pomodoroDuration = 25,
    this.longBreakDuration = 15,
    this.shortBreakDuration = 5,
  });

  UserPreferences copyWith({
    MyThemes? theme,
    int? pomodoroDuration,
    int? longBreakDuration,
    int? shortBreakDuration,
  }) {
    return UserPreferences(
      theme: theme ?? this.theme,
      pomodoroDuration: pomodoroDuration ?? this.pomodoroDuration,
      shortBreakDuration: shortBreakDuration ?? this.shortBreakDuration,
      longBreakDuration: longBreakDuration ?? this.longBreakDuration,
    );
  }
}
