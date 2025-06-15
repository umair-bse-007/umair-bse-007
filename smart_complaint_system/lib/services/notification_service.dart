import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );
    await _notificationsPlugin.initialize(initializationSettings);
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      Supabase.instance.client
          .from('complaints')
          .stream(primaryKey: ['id'])
          .eq('student_id', user.id)
          .listen((List<Map<String, dynamic>> data) {
        if (data.isNotEmpty) {
          final complaint = data.first;
          _showNotification(
            'Complaint Status Update',
            'Your complaint "${complaint['title']}" is now ${complaint['status']}',
          );
        }
      });
    }
  }

  Future<void> _showNotification(String title, String body) async {
    const notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        'complaint_channel',
        'Complaint Updates',
        importance: Importance.high,
      ),
    );
    await _notificationsPlugin.show(
      0,
      title,
      body,
      notificationDetails,
    );
  }
}