import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:touhoudoro/models/user_preferences.dart';
import 'package:touhoudoro/presentation/providers/preferences_provider.dart';
import 'package:provider/provider.dart';

class PomodoroSettings extends StatelessWidget {
  const PomodoroSettings({super.key});

  static final List<DropdownMenuEntry<MyThemes>> menuEntries =
      UnmodifiableListView<DropdownMenuEntry<MyThemes>>(
        MyThemes.values.map<DropdownMenuEntry<MyThemes>>(
          (name) => DropdownMenuEntry(value: name, label: name.name),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final preferencesProvider = context.watch<PreferencesProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Configuración')),
      body: Column(
        children: [
          SizedBox(height: 20),
          ListTitleSetting(
            title: 'Duración de pomodoro',
            sliderLabel: preferencesProvider.preferences.pomodoroDuration
                .toString(),
            sliderValue: preferencesProvider.preferences.pomodoroDuration
                .toDouble(),
            funtion: (value) {
              preferencesProvider.updatePomodoroDuration(value.toInt());
            },
          ),
          ListTitleSetting(
            title: 'Duración de descanzo corto',
            sliderLabel: preferencesProvider.preferences.shortBreakDuration
                .toString(),
            sliderValue: preferencesProvider.preferences.shortBreakDuration
                .toDouble(),
            funtion: (value) {
              preferencesProvider.updateShortBreakDuration(value.toInt());
            },
            max: 30,
            divisions: 5,
          ),
          ListTitleSetting(
            title: 'Duración de descanzo largo',
            sliderLabel: preferencesProvider.preferences.longBreakDuration
                .toString(),
            sliderValue: preferencesProvider.preferences.longBreakDuration
                .toDouble(),
            funtion: (value) {
              preferencesProvider.updateLongBreakDuration(value.toInt());
            },
          ),
          Divider(height: 2),
          ListTile(
            title: Text('Tema'),
            trailing: Consumer<PreferencesProvider>(
              builder: (context, provider, child) {
                return DropdownButton<MyThemes>(
                  icon: Icon(Icons.keyboard_arrow_down),
                  style: TextStyle(fontSize: 18),
                  value: provider.preferences.theme,
                  items: MyThemes.values.map((theme) {
                    return DropdownMenuItem(
                      value: theme,
                      child: Text(theme.name),
                    );
                  }).toList(),
                  onChanged: (theme) {
                    if (theme != null) {
                      provider.updateTheme(theme);
                    }
                  },
                );
              },
            ),
          ),
          Divider(height: 2),
          ListTile(
            title: Text('Sonido de notificación'),
            trailing: Consumer<PreferencesProvider>(
              builder: (context, provider, child) {
                return DropdownButton<NotificationSounds>(
                  icon: Icon(Icons.keyboard_arrow_down),
                  style: TextStyle(fontSize: 18),
                  value: provider.preferences.notificationSound,
                  items: NotificationSounds.values.map((sound) {
                    return DropdownMenuItem(
                      value: sound,
                      child: Text(sound.name.replaceAll('_', ' ')),
                    );
                  }).toList(),
                  onChanged: (sound) {
                    if (sound != null) {
                      provider.updateNotificationSound(sound);
                    }
                  },
                );
              },
            ),
          ),
          Divider(height: 2),
        ],
      ),
    );
  }
}

class ListTitleSetting extends StatefulWidget {
  final String title;
  final String sliderLabel;
  final double sliderValue;
  final double max;
  final double min;
  final int? divisions;
  final Function(double value) funtion;
  const ListTitleSetting({
    super.key,
    required this.title,
    required this.sliderLabel,
    required this.sliderValue,
    required this.funtion,
    this.max = 60,
    this.min = 5,
    this.divisions = 11,
  });

  @override
  State<ListTitleSetting> createState() => _ListTitleSettingState();
}

class _ListTitleSettingState extends State<ListTitleSetting> {
  bool show = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(height: 2),
        ListTile(
          title: Text(widget.title),
          onTap: () {
            setState(() {
              show = !show;
            });
          },
          trailing: Icon(
            show ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          ),
        ),
        if (show)
          Slider(
            min: widget.min,
            max: widget.max,
            label: '${widget.sliderLabel} mins',
            divisions: widget.divisions,
            value: widget.sliderValue,
            onChanged: widget.funtion,
          ),
      ],
    );
  }
}
