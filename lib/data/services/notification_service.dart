import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:todoapp/data/models/todo.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // 1. Initialize Plugin
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // 2. Request Notification Permission via permission_handler
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }

    // 3. Request Exact Alarm Permission for Android
    final androidPlugin =
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
        // The method to request this permission might vary slightly by version,
        // but this is a common approach.
        // If this specific call fails, it may need to be wrapped in a check for the device's Android version.
        try {
          await androidPlugin.requestExactAlarmsPermission();
        } catch (e) {
          debugPrint("Failed to request exact alarm permission: $e");
        }
    }

    // 4. Initialize Timezones
    tz.initializeTimeZones();
  }

  void scheduleNotification(Todo todo) async {
    // Ensure permissions are granted before scheduling
    if (!(await Permission.notification.isGranted)) {
      debugPrint("Notification permission not granted. Cannot schedule.");
      return;
    }

    final tz.TZDateTime scheduledDate = tz.TZDateTime.from(todo.dueDate, tz.local)
        .subtract(const Duration(minutes: 5));

    if (scheduledDate.isAfter(tz.TZDateTime.now(tz.local))) {
      await flutterLocalNotificationsPlugin.zonedSchedule(
        todo.hashCode, // Use a unique integer ID
        'Todo Reminder',
        'Your task "${todo.title}" is due in 5 minutes!',
        scheduledDate,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'todo_reminders',
            'Todo Reminders',
            channelDescription: 'Reminders for todo tasks',
            importance: Importance.max,
            priority: Priority.high,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    }
  }

  void cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }
}
