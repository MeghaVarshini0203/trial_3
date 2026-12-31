import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../models/daily_safety_tip.dart';

/// Abstraction over local notification delivery for testability.
abstract class NotificationBackend {
  Future<bool> initialize();
  Future<bool> requestPermission();
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String channelId,
    required String channelName,
  });
  Future<void> cancel(int id);
}

/// Android/Flutter implementation backed by `flutter_local_notifications`.
class FlutterLocalNotificationBackend implements NotificationBackend {
  FlutterLocalNotificationBackend({
    FlutterLocalNotificationsPlugin? plugin,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  @override
  Future<bool> initialize() async {
    if (_initialized) return true;
    tz.initializeTimeZones();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    final result = await _plugin.initialize(initSettings);
    _initialized = result ?? true;
    return _initialized;
  }

  @override
  Future<bool> requestPermission() async {
    await initialize();
    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidImpl == null) return true;
    final granted = await androidImpl.requestNotificationsPermission();
    return granted ?? false;
  }

  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String channelId,
    required String channelName,
  }) async {
    await initialize();
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
    );

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduled,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  @override
  Future<void> cancel(int id) async {
    if (!_initialized) return;
    await _plugin.cancel(id);
  }
}

/// Manages optional local learning reminders and daily ATM safety notifications.
class NotificationService {
  NotificationService({
    NotificationBackend? backend,
  }) : _backend = backend ?? FlutterLocalNotificationBackend();

  final NotificationBackend _backend;

  static const int learningReminderId = 1001;
  static const int dailyTipNotificationId = 1002;

  Future<bool> applyPreferences({
    required bool learningReminder,
    required bool dailyTip,
    required int hour,
    required int minute,
  }) async {
    try {
      if (learningReminder || dailyTip) {
        final granted = await _backend.requestPermission();
        if (!granted) {
          return false;
        }
      }

      if (learningReminder) {
        await _backend.scheduleDaily(
          id: learningReminderId,
          title: 'Cashora Learning Reminder',
          body: 'Continue your ATM safety modules and stay prepared.',
          hour: hour,
          minute: minute,
          channelId: 'cashora_learning_reminders',
          channelName: 'Learning Reminders',
        );
      } else {
        await _backend.cancel(learningReminderId);
      }

      if (dailyTip) {
        final tip = DailySafetyTip.catalog.first;
        await _backend.scheduleDaily(
          id: dailyTipNotificationId,
          title: 'Daily ATM Safety Tip: ${tip.title}',
          body: tip.tip,
          hour: hour,
          minute: minute,
          channelId: 'cashora_daily_tips',
          channelName: 'Daily ATM Safety Tips',
        );
      } else {
        await _backend.cancel(dailyTipNotificationId);
      }

      return true;
    } catch (error) {
      debugPrint('NotificationService error: $error');
      return false;
    }
  }
}
