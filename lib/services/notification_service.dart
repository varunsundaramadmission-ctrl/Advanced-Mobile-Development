import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
  }

  static Future<void> showOrderConfirmation() async {
    const androidDetails = AndroidNotificationDetails(
      'foodie_orders',
      'Order updates',
      channelDescription: 'Local order confirmation notifications',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    const details = NotificationDetails(android: androidDetails);
    await _plugin.show(
      1,
      'FoodieGo',
      'Your demo order has been confirmed!',
      details,
    );
  }
}
