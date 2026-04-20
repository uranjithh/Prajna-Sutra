import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const _channelId = 'prajna_daily';
  static const _channelName = 'Daily Reminders';
  static const _channelDesc = 'Daily learning reminders from Prajna Sutra';

  // ── INIT ──────────────────────────────────────────────────────────────────

  static Future<void> init() async {
    tz.initializeTimeZones();

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _notifications.initialize(
      const InitializationSettings(android: android),
    );

    // High-importance channel required for Android 8+
    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            _channelId,
            _channelName,
            description: _channelDesc,
            importance: Importance.high,
          ),
        );
  }

  // ── PERMISSIONS ───────────────────────────────────────────────────────────

  /// Call this after onboarding completes or from the Settings screen.
  static Future<void> requestPermission() async {
    final android = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
    await android?.requestExactAlarmsPermission();
  }

  // ── SCHEDULE ALL ──────────────────────────────────────────────────────────

  /// Cancels all existing notifications then rebuilds the full schedule.
  /// Call on app start (after onboarding) and whenever streak/unread changes.
  static Future<void> scheduleAll(int unreadCount, int streak) async {
    await _notifications.cancelAll();

    // Daily slots in device-local timezone.
    // Nothing fires after 9 PM — silent nights guaranteed.
    final List<(int id, int hour, int minute, String body)> dailySlots = [
      (1, 5,  0, 'Good morning! Rise with wisdom. ☀️'),
      (2, 6,  0, 'Day $streak streak! Keep the momentum going. 🔥'),
      (3, 9,  0, '$unreadCount articles waiting — let\'s go! 📰'),
      (4, 12, 0, 'Lunch break = brain boost. 🧠'),
      (5, 18, 0, 'Evening session: power up your mind. ⚡'),
      (6, 21, 0, 'Final call — complete today\'s reading! 🌙'),
    ];

    for (final (id, hour, minute, body) in dailySlots) {
      await _scheduleDaily(id: id, hour: hour, minute: minute, body: body);
    }

    // Saturday 8 AM Eastern Time — Wealth Wisdom reminder
    await _scheduleSaturdayET();
  }

  // ── INTERNAL HELPERS ──────────────────────────────────────────────────────

  static Future<void> _scheduleDaily({
    required int id,
    required int hour,
    required int minute,
    required String body,
  }) async {
    final now = tz.TZDateTime.now(tz.local);

    // Schedule for today; if that time has passed, push to tomorrow.
    var next = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (next.isBefore(now)) {
      next = next.add(const Duration(days: 1));
    }

    await _notifications.zonedSchedule(
      id,
      'Prajna Sutra',
      body,
      next,
      _details(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time, // repeats daily at same time
    );
  }

  static Future<void> _scheduleSaturdayET() async {
    final et = tz.getLocation('America/New_York');
    final now = tz.TZDateTime.now(et);

    // Start from today at 8 AM ET and advance day-by-day to next Saturday.
    var next = tz.TZDateTime(et, now.year, now.month, now.day, 8, 0);
    while (next.weekday != DateTime.saturday || next.isBefore(now)) {
      // Rebuild at exact 8 AM after adding 1 day — handles DST correctly.
      next = next.add(const Duration(days: 1));
      next = tz.TZDateTime(et, next.year, next.month, next.day, 8, 0);
    }

    await _notifications.zonedSchedule(
      10,
      '💰 Wealth Wisdom Saturday',
      'Your weekly wealth briefing is ready. Invest in knowledge!',
      next,
      _details(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime, // repeats weekly
    );
  }

  static NotificationDetails _details() => const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
          icon: '@mipmap/ic_launcher',
        ),
      );

  static Future<void> cancelAll() => _notifications.cancelAll();
}
