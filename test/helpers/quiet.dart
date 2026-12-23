import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:toefl_master/services/reminder_service.dart';
import 'package:toefl_master/services/sound_service.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/state/reminder_providers.dart';

/// Records the reminders instead of scheduling notifications.
class FakeReminderScheduler implements ReminderScheduler {
  List<ReminderSlot> slots = const [];
  int permissionAsks = 0;

  @override
  Future<void> init() async {}

  @override
  Future<bool> requestPermission() async {
    permissionAsks++;
    return true;
  }

  @override
  Future<void> replace(List<ReminderSlot> slots) async => this.slots = slots;
}

/// Widget tests have no audio or notification plugin: sounds are recorded,
/// not played, and reminders are recorded, not scheduled.
List<Override> quietOverrides({FakeReminderScheduler? reminders}) => [
  soundFactoryProvider.overrideWithValue(SoundService.silent),
  reminderSchedulerProvider.overrideWithValue(
    reminders ?? FakeReminderScheduler(),
  ),
];
