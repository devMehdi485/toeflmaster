import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// One reminder to show at [at] (local time).
class ReminderSlot {
  const ReminderSlot({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
  });
  final int id;
  final DateTime at;
  final String title;
  final String body;

  @override
  String toString() => '#$id $at';
}

/// Where reminders go: the phone's notifications, or a fake in tests.
abstract interface class ReminderScheduler {
  Future<void> init();

  /// Asks for the notification permission (Android 13+). False if refused.
  Future<bool> requestPermission();
  Future<void> replace(List<ReminderSlot> slots);
}

/// The daily study reminder: one notification a day at the chosen time, for
/// the next days. Rescheduled when the app opens, after each session and
/// when the settings change, so a day already studied gets none.
///
/// One-shot notifications rather than a repeating one: today's can be
/// skipped once the learner has studied, and each day can say something
/// different.
abstract final class ReminderPlanner {
  static const firstId = 7100;
  static const days = 7;

  /// Local times of the next reminders: today's if it is still ahead and
  /// the learner has not studied yet, then one a day.
  static List<DateTime> times({
    required DateTime now,
    required int minutes,
    required bool studiedToday,
  }) {
    final out = <DateTime>[];
    for (var d = 0; out.length < days; d++) {
      final at = DateTime(
        now.year,
        now.month,
        now.day + d,
        minutes ~/ 60,
        minutes % 60,
      );
      if (d == 0 && (studiedToday || !at.isAfter(now))) continue;
      out.add(at);
    }
    return out;
  }
}

/// [ReminderScheduler] on flutter_local_notifications.
class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler({
    required this.channelName,
    required this.channelDescription,
  });

  final String Function() channelName;
  final String Function() channelDescription;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  Future<void> init() async {
    if (_ready || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_notification'),
        ),
      );
      _ready = true;
    } on Object catch (e) {
      debugPrint('Reminders off: $e');
    }
  }

  @override
  Future<bool> requestPermission() async {
    await init();
    if (!_ready) return false;
    try {
      return await _android?.requestNotificationsPermission() ?? false;
    } on Object {
      return false;
    }
  }

  @override
  Future<void> replace(List<ReminderSlot> slots) async {
    await init();
    if (!_ready) return;
    try {
      await _replace(slots);
    } on Object catch (e) {
      debugPrint('Reminders not scheduled: $e');
    }
  }

  Future<void> _replace(List<ReminderSlot> slots) async {
    for (var i = 0; i < ReminderPlanner.days + 1; i++) {
      await _plugin.cancel(id: ReminderPlanner.firstId + i);
    }
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'study_reminder',
        channelName(),
        channelDescription: channelDescription(),
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        category: AndroidNotificationCategory.reminder,
      ),
    );
    for (final s in slots) {
      await _plugin.zonedSchedule(
        id: s.id,
        title: s.title,
        body: s.body,
        // The instant, in UTC: the phone's time zone rules already placed
        // it at the right local time, summer time included.
        scheduledDate: tz.TZDateTime.from(s.at, tz.UTC),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
