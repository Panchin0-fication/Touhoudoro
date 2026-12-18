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

    //Sound channels
    const channelMukyu = AndroidNotificationChannel(
      'mukyu',
      'Mukyu',
      description: 'Notificaciones con sonido propio',
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('mukyu'),
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channelMukyu);

    const channelBaka = AndroidNotificationChannel(
      'baka',
      'Baka',
      description: 'Notificaciones con sonido propio',
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('baka'),
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channelBaka);

    const channelPichuun = AndroidNotificationChannel(
      'pichuun',
      'Pichuun',
      description: 'Notificaciones con sonido propio',
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('pichuun'),
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channelPichuun);

    const channelOku = AndroidNotificationChannel(
      'oku_Alarm',
      'Alertas',
      description: 'Notificaciones con sonido propio',
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('oku_Alarm'),
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channelOku);

    const channelLife = AndroidNotificationChannel(
      'life_item',
      'Alertas',
      description: 'Notificaciones con sonido propio',
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('life_item'),
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channelLife);
  }

  Future<void> scheduleNotification(
    String soundNotification,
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
          soundNotification,
          title,
          channelDescription: body,
          importance: Importance.max,
          priority: Priority.high,
          sound: RawResourceAndroidNotificationSound(soundNotification),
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
