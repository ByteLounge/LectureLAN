import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _notifications.initialize(settings);
  }

  static Future<void> show(String message) async {
    const android = AndroidNotificationDetails('id', 'Timetable Updates',
        importance: Importance.high);
    const notificationDetails = NotificationDetails(android: android);
    await _notifications.show(0, 'New Timetable Update', message, notificationDetails);
  }
}