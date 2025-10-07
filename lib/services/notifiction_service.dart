import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    // إعدادات Android
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);

    await _plugin.initialize(initSettings);


    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestPermission();

    tz.initializeTimeZones();
  }


  static Future<void> scheduleHabitNotification({
    required String habitId,
    required String habitName,
    required DateTime habitTime,
    required DateTime endDate,
    required String repeatType, // "Once", "Daily", "Weekly"
  }) async {
    tz.TZDateTime start = tz.TZDateTime.from(habitTime, tz.local);
    tz.TZDateTime end = tz.TZDateTime.from(endDate, tz.local);

    // حماية من الوقت الماضي
    final now = tz.TZDateTime.now(tz.local);
    if (end.isBefore(now)) return; // إذا انتهت الفترة، لا ننشئ إشعار
    if (start.isBefore(now)) start = now.add(const Duration(seconds: 1));

    int notifId = habitId.hashCode.abs();

    const androidDetails = AndroidNotificationDetails(
      'habit_channel',
      'Habit Reminders',
      channelDescription: 'تنبيهات العادات',
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);

    if (repeatType == "Once") {
      await _plugin.zonedSchedule(
        notifId,
        'Habit Reminder',
        'Time to: $habitName',
        start,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      );
    } else if (repeatType == "Daily") {
      tz.TZDateTime current = start;
      int i = 0;
      List<Future> futures = [];
      while (current.isBefore(end) || current.isAtSameMomentAs(end)) {
        futures.add(_plugin.zonedSchedule(
            notifId + i,
            'Habit Reminder',
            'Time to: $habitName',
            current,
            details,
            androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
            uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,));
        current = current.add(const Duration(days: 1));
        i++;
      }
      await Future.wait(futures);
    } else if (repeatType == "Weekly") {
      tz.TZDateTime current = start;
      int i = 0;
      List<Future> futures = [];
      while (current.isBefore(end) || current.isAtSameMomentAs(end)) {
        futures.add(_plugin.zonedSchedule(
          notifId + i,
          'Habit Reminder',
          'Time to: $habitName',
          current,
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        ));
        current = current.add(const Duration(days: 7));
        i++;
      }
      await Future.wait(futures);
    }
  }
}