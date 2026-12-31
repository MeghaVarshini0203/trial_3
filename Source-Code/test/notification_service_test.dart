import 'package:flutter_test/flutter_test.dart';

import 'package:cashora/services/notification_service.dart';

class _FakeNotificationBackend implements NotificationBackend {
  bool permissionGranted = true;
  bool permissionRequested = false;
  final Map<int, ({int hour, int minute, String title})> scheduled = {};
  final List<int> cancelled = [];

  @override
  Future<bool> initialize() async => true;

  @override
  Future<bool> requestPermission() async {
    permissionRequested = true;
    return permissionGranted;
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
    scheduled[id] = (hour: hour, minute: minute, title: title);
  }

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
    scheduled.remove(id);
  }
}

void main() {
  test(
    'NotificationService schedules enabled reminders and cancels disabled ones',
    () async {
      final backend = _FakeNotificationBackend();
      final service = NotificationService(backend: backend);

      final ok = await service.applyPreferences(
        learningReminder: true,
        dailyTip: true,
        hour: 20,
        minute: 30,
      );

      expect(ok, isTrue);
      expect(backend.permissionRequested, isTrue);
      expect(
        backend.scheduled[NotificationService.learningReminderId]?.hour,
        20,
      );
      expect(
        backend.scheduled[NotificationService.dailyTipNotificationId]?.minute,
        30,
      );

      await service.applyPreferences(
        learningReminder: false,
        dailyTip: false,
        hour: 20,
        minute: 30,
      );

      expect(
        backend.cancelled,
        containsAll([
          NotificationService.learningReminderId,
          NotificationService.dailyTipNotificationId,
        ]),
      );
    },
  );

  test(
    'NotificationService returns false when notification permission is denied',
    () async {
      final backend = _FakeNotificationBackend()..permissionGranted = false;
      final service = NotificationService(backend: backend);

      final ok = await service.applyPreferences(
        learningReminder: true,
        dailyTip: false,
        hour: 19,
        minute: 0,
      );

      expect(ok, isFalse);
      expect(backend.scheduled, isEmpty);
    },
  );
}
