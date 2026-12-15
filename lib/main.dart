import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:touhoudoro/presentation/providers/preferences_provider.dart';
import 'package:touhoudoro/presentation/providers/timer_pomodoro.dart';
import 'package:touhoudoro/presentation/screens/start_pomodoro.dart';
import 'package:touhoudoro/services/notification_service.dart';
import 'package:touhoudoro/themes/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferencesProvider = PreferencesProvider();
  await preferencesProvider.loadPreferences();

  final notificationService = NotificationService();
  notificationService.init();

  runApp(
    ChangeNotifierProvider.value(
      value: preferencesProvider,
      child: MyApp(notificationService: notificationService),
    ),
  );
}

class MyApp extends StatelessWidget {
  final NotificationService notificationService;
  const MyApp({super.key, required this.notificationService});

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProxyProvider<PreferencesProvider, TimerPomodoro>(
          create: (_) =>
              TimerPomodoro(notificationService: notificationService),
          update: (_, preferences, timer) {
            timer!.updatePreferences(preferences);
            return timer;
          },
        ),
        Provider<NotificationService>.value(value: notificationService),
      ],
      child: Consumer<PreferencesProvider>(
        builder: (context, preferences, _) => MaterialApp(
          navigatorKey: navigatorKey,
          theme: AppThemes.getTheme(preferences.preferences.theme),
          title: 'Touhoudoro',
          debugShowCheckedModeBanner: false,
          home: const StartPomodoro(),
        ),
      ),
    );
  }
}
