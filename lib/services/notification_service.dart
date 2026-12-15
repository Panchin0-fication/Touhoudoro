import 'package:timezone/data/latest.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    initializeTimeZones();

    setLocalLocation(getLocation('Mexico/BajaNorte'));

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/launcher_icon',
    );
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings();
    const InitializationSettings initializationSettings =
        InitializationSettings(android: androidSettings, iOS: iosSettings);
    await notificationsPlugin.initialize(settings: initializationSettings);

    //Mukyu sound to the notifications
    const channel = AndroidNotificationChannel(
      'mukyu',
      'Alertas',
      description: 'Notificaciones con sonido propio',
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('mukyu'),
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  Future<void> scheduleNotification(
    int id,
    String title,
    String body,
    DateTime later,
  ) async {
    TZDateTime scheduledDate = TZDateTime.from(later, local);

    await notificationsPlugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'mukyu',
          title,
          channelDescription: body,
          importance: Importance.max,
          priority: Priority.high,
          sound: RawResourceAndroidNotificationSound('mukyu'),
          playSound: true,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  Future<void> cancelScheduleNotification() async {
    await notificationsPlugin.cancelAll();
  }
}
