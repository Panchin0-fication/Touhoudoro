import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:touhoudoro/presentation/providers/timer_pomodoro.dart';
import 'package:touhoudoro/presentation/screens/pomodoro_settings.dart';
import 'package:touhoudoro/presentation/widgets/themed_background.dart';

class StartPomodoro extends StatelessWidget {
  const StartPomodoro({super.key});

  //Widget displayButtons(){return class Placeholder();};
  @override
  Widget build(BuildContext context) {
    final timerProvider = context.watch<TimerPomodoro>();

    final Size size = MediaQuery.sizeOf(context);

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
                IconButton(
                  onPressed: () => navigateToSettings(),
                  icon: Icon(Icons.abc),
                ),
                Container(width: 100),
                Icon(Icons.abc_sharp),
              ],
            ),
            Container(
              height: size.height - 180,
              alignment: Alignment.center,
              child: Text(
                timerProvider.formatedTime,
                style: TextStyle(
                  color: timerProvider.isBreak
                      ? Theme.of(context).colorScheme.secondary
                      : Theme.of(context).colorScheme.primary,
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            //Spacer(),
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
