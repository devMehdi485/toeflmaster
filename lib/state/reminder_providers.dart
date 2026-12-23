import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../services/reminder_service.dart';
import 'account_providers.dart';
import 'progress_providers.dart';
import 'providers.dart';

AppLocalizations _l10n(Ref ref) =>
    lookupAppLocalizations(interfaceLanguage(ref).locale);

/// The phone's notifications, replaced by a fake in tests.
final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => LocalReminderScheduler(
    channelName: () => _l10n(ref).reminderChannel,
    channelDescription: () => _l10n(ref).reminderChannelHint,
  ),
);

/// Keeps the next week of daily reminders in step with the settings, the
/// account and today's study.
class ReminderController {
  ReminderController(this._ref);
  final Ref _ref;
  Timer? _debounce;

  static const _askedKey = 'reminderPermissionAsked';

  /// At launch: asks for the permission once, then schedules.
  Future<void> start() async {
    final prefs = _ref.read(sharedPreferencesProvider);
    if (_ref.read(settingsProvider).reminderOn &&
        !(prefs.getBool(_askedKey) ?? false)) {
      await prefs.setBool(_askedKey, true);
      await _ref.read(reminderSchedulerProvider).requestPermission();
    }
    schedule();
  }

  /// The learner turned the reminder on: asks for the permission again.
  Future<bool> enable() =>
      _ref.read(reminderSchedulerProvider).requestPermission();

  void schedule() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () {
      unawaited(apply());
    });
  }

  /// Replaces the pending reminders. Public for tests.
  Future<void> apply() async {
    final scheduler = _ref.read(reminderSchedulerProvider);
    final s = _ref.read(settingsProvider);
    final progress = _ref.read(progressProvider);
    if (!s.reminderOn || !_ref.read(authProvider).signedIn) {
      await scheduler.replace(const []);
      return;
    }
    if (progress == null) return;
    final l = _l10n(_ref);
    final now = _ref.read(clockProvider)();
    final times = ReminderPlanner.times(
      now: now,
      minutes: s.reminderMinutes,
      studiedToday: progress.studiedToday,
    );
    final exam = s.examDate;
    final slots = <ReminderSlot>[];
    for (final (i, at) in times.indexed) {
      final left = exam == null
          ? null
          : DateTime(
              exam.year,
              exam.month,
              exam.day,
            ).difference(DateTime(at.year, at.month, at.day)).inDays;
      final String body;
      if (left != null && left >= 0 && left <= 14) {
        body = l.reminderBodyExam(left);
      } else if (i == 0 && progress.streak > 0) {
        body = l.reminderBodyStreak(progress.streak);
      } else {
        final m = s.sessionMinutes;
        body = l.reminderBody(
          m % 60 == 0 ? l.hoursShort(m ~/ 60) : l.minutesShort(m),
        );
      }
      slots.add(
        ReminderSlot(
          id: ReminderPlanner.firstId + i,
          at: at,
          title: l.reminderTitle,
          body: body,
        ),
      );
    }
    await scheduler.replace(slots);
  }

  void dispose() => _debounce?.cancel();
}

final reminderControllerProvider = Provider<ReminderController>((ref) {
  final c = ReminderController(ref);
  ref.listen(
    settingsProvider.select(
      (s) => (
        s.reminderOn,
        s.reminderMinutes,
        s.languageCode,
        s.sessionMinutes,
        s.examDate,
      ),
    ),
    (_, _) => c.schedule(),
  );
  ref.listen(
    progressProvider.select((p) => (p?.studiedToday, p?.streak)),
    (_, _) => c.schedule(),
  );
  ref.listen(authProvider.select((a) => a.signedIn), (_, _) => c.schedule());
  ref.onDispose(c.dispose);
  return c;
});
