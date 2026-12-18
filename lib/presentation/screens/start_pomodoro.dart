import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:touhoudoro/presentation/providers/timer_pomodoro.dart';
import 'package:touhoudoro/presentation/screens/pomodoro_settings.dart';
import 'package:touhoudoro/presentation/widgets/themed_background.dart';
import 'package:touhoudoro/themes/app_theme_extension.dart';

class StartPomodoro extends StatelessWidget {
  const StartPomodoro({super.key});

  //Widget displayButtons(){return class Placeholder();};
  @override
  Widget build(BuildContext context) {
    final timerProvider = context.watch<TimerPomodoro>();

    final Size size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context).extension<AppThemeExtension>()!;
    void navigateToSettings() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PomodoroSettings()),
      );
    }

    return Scaffold(
      body: ThemedBackground(
        child: Column(
          children: [
            Container(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(width: 230),
                IconButton(
                  onPressed: () => navigateToSettings(),
                  icon: Icon(
                    Icons.settings_sharp,
                    color: Colors.white,
                    shadows: [
                      Shadow(offset: Offset(-1, -1), color: Colors.black),
                      Shadow(offset: Offset(1, -1), color: Colors.black),
                      Shadow(offset: Offset(1, 1), color: Colors.black),
                      Shadow(offset: Offset(-1, 1), color: Colors.black),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: size.height / 3.1),
            Text(
              timerProvider.formatedTime,
              style: TextStyle(
                color: timerProvider.isBreak
                    ? theme.secondaryTextColor
                    : Theme.of(context).colorScheme.primary,
                shadows: [
                  Shadow(offset: Offset(-1.5, -1.5), color: Colors.black),
                  Shadow(offset: Offset(1.5, -1.5), color: Colors.black),
                  Shadow(offset: Offset(1.5, 1.5), color: Colors.black),
                  Shadow(offset: Offset(-1.5, 1.5), color: Colors.black),
                ],
                fontSize: 73,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: size.height / 5),

            Row(
              spacing: 30,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!timerProvider.isActive)
                  ElevatedButton(
                    onPressed: () {
                      timerProvider.startPomodoro();
                    },
                    child: Text(
                      timerProvider.isFresh ? 'Iniciar' : 'Continuar',
                    ),
                  ),
                if (timerProvider.isActive || !timerProvider.isFresh)
                  ElevatedButton(
                    onPressed: () => {
                      timerProvider.isActive
                          ? timerProvider.pauseTimer()
                          : timerProvider.stopPomodoro(),
                    },
                    child: Text(timerProvider.isActive ? 'Pausar' : 'Detener'),
                  ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
