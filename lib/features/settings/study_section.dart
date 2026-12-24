import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../data/settings_repository.dart';
import '../../services/sound_service.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../state/reminder_providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../session/session_sheet.dart';

/// The study tracks bundled with the app (none until they are added).
final musicTracksProvider = FutureProvider<List<String>>(
  (ref) => ref.watch(soundServiceProvider).tracks(),
);

/// Settings: the exam date, the usual session length and the daily
/// reminder.
class StudySection extends ConsumerWidget {
  const StudySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final countdown = ref.watch(examCountdownProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final reminder = TimeOfDay(
      hour: s.reminderMinutes ~/ 60,
      minute: s.reminderMinutes % 60,
    );

    Future<void> pickDate() async {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final picked = await showDatePicker(
        context: context,
        initialDate: s.examDate != null && !s.examDate!.isBefore(today)
            ? s.examDate!
            : today.add(const Duration(days: 30)),
        firstDate: today,
        lastDate: today.add(const Duration(days: 730)),
        helpText: l.examDate,
      );
      if (picked != null) {
        await notifier.update((x) => x.copyWith(examDate: () => picked));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.studyHeader),
        const SizedBox(height: Space.sm),
        AppCard(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.lg,
            vertical: Space.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event_outlined),
                title: Text(l.examDate),
                subtitle: Text(
                  s.examDate == null
                      ? l.examDateHint
                      : '${DateFormat.yMMMMd(locale).format(s.examDate!)}${countdown == null ? '' : ' • ${l.examIn(countdown)}'}',
                ),
                trailing: s.examDate == null
                    ? const Icon(Icons.chevron_right)
                    : IconButton(
                        tooltip: l.examDateClear,
                        icon: const Icon(Icons.close),
                        onPressed: () => notifier.update(
                          (x) => x.copyWith(examDate: () => null),
                        ),
                      ),
                onTap: pickDate,
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Space.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l.sessionLengthSetting, style: context.text.bodyLarge),
                    const SizedBox(height: Space.sm),
                    SegmentedButton<int>(
                      showSelectedIcon: false,
                      segments: [
                        for (final m in SettingsRepository.sessionChoices)
                          ButtonSegment(
                            value: m,
                            label: Text(durationLabel(l, m)),
                          ),
                      ],
                      selected: {s.sessionMinutes},
                      onSelectionChanged: (v) => notifier.update(
                        (x) => x.copyWith(sessionMinutes: v.first),
                      ),
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      sessionFormatHint(l, s.sessionMinutes),
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.reminderTime),
                subtitle: Text(l.reminderHint(reminder.format(context))),
                value: s.reminderOn,
                onChanged: (v) async {
                  await notifier.update((x) => x.copyWith(reminderOn: v));
                  if (v) await ref.read(reminderControllerProvider).enable();
                },
              ),
              if (s.reminderOn)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.reminderAt),
                  trailing: Text(
                    reminder.format(context),
                    style: monoStyle(context, size: 15),
                  ),
                  onTap: () async {
                    final t = await showTimePicker(
                      context: context,
                      initialTime: reminder,
                    );
                    if (t != null) {
                      await notifier.update(
                        (x) =>
                            x.copyWith(reminderMinutes: t.hour * 60 + t.minute),
                      );
                    }
                  },
                ),
            ],
          ),
        ),
        const SizedBox(height: Space.xl),
        const SoundSection(),
      ],
    );
  }
}

/// Settings: sound effects, and the study music when tracks are bundled.
class SoundSection extends ConsumerWidget {
  const SoundSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final tracks = ref.watch(musicTracksProvider).value ?? const <String>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.soundHeader),
        const SizedBox(height: Space.sm),
        AppCard(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.lg,
            vertical: Space.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.soundEffects),
                subtitle: Text(l.soundEffectsHint),
                value: s.soundEffects,
                onChanged: (v) async {
                  await notifier.update((x) => x.copyWith(soundEffects: v));
                  // Lets the learner hear what was turned on.
                  if (v) await ref.read(soundServiceProvider).play(Sfx.correct);
                },
              ),
              if (tracks.isNotEmpty) ...[
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.studyMusic),
                  subtitle: Text(l.studyMusicHint),
                  value: s.music,
                  onChanged: (v) =>
                      notifier.update((x) => x.copyWith(music: v)),
                ),
                if (s.music)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Space.sm),
                    child: Row(
                      children: [
                        Icon(
                          Icons.volume_down,
                          color: context.colors.onSurfaceVariant,
                        ),
                        Expanded(
                          child: Slider(
                            value: s.musicVolume,
                            min: 0.05,
                            max: 1,
                            label: l.percentValue(
                              (s.musicVolume * 100).round(),
                            ),
                            semanticFormatterCallback: (v) =>
                                l.percentValue((v * 100).round()),
                            onChanged: (v) => notifier.update(
                              (x) => x.copyWith(musicVolume: v),
                            ),
                          ),
                        ),
                        Icon(
                          Icons.volume_up,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
