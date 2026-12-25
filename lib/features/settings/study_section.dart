import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../data/settings_repository.dart';
import '../../services/sound_service.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../state/reminder_providers.dart';
import '../../ui/labels.dart';
import '../../ui/tab_kit.dart';
import '../../ui/theme.dart';
import '../session/session_sheet.dart';

/// The study tracks bundled with the app (none until they are added).
final musicTracksProvider = FutureProvider<List<String>>(
  (ref) => ref.watch(soundServiceProvider).tracks(),
);

/// Settings: the goal (exam date, target, time per day), the usual
/// session length and the daily reminder.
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

    return SettingsGroup(
      title: l.studyHeader,
      children: [
        SettingsTile(
          icon: Icons.flag_outlined,
          title: l.myGoal,
          subtitle:
              '${bandText(context, s.targetBand)} • '
              '${s.examDate == null ? l.goalNoDate : DateFormat.yMMMMd(locale).format(s.examDate!)}'
              '${countdown == null ? '' : ' • ${l.examIn(countdown)}'}',
          onTap: () => context.push('/goal'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.lg,
            vertical: Space.md,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const IconTile(icon: Icons.timer_outlined, size: 40),
              const SizedBox(width: Space.lg),
              Expanded(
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
            ],
          ),
        ),
        SettingsTile(
          icon: Icons.notifications_outlined,
          title: l.reminderTime,
          subtitle: l.reminderHint(reminder.format(context)),
          value: s.reminderOn,
          onChanged: (v) async {
            await notifier.update((x) => x.copyWith(reminderOn: v));
            if (v) await ref.read(reminderControllerProvider).enable();
          },
        ),
        if (s.reminderOn)
          SettingsTile(
            icon: Icons.schedule,
            title: l.reminderAt,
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
                  (x) => x.copyWith(reminderMinutes: t.hour * 60 + t.minute),
                );
              }
            },
          ),
      ],
    );
  }
}

/// Rows for the sound effects, and the study music when tracks are
/// bundled, to put in a [SettingsGroup].
List<Widget> soundTiles(BuildContext context, WidgetRef ref) {
  final l = context.l10n;
  final s = ref.watch(settingsProvider);
  final notifier = ref.read(settingsProvider.notifier);
  final tracks = ref.watch(musicTracksProvider).value ?? const <String>[];
  return [
    SettingsTile(
      icon: Icons.volume_up_outlined,
      title: l.soundEffects,
      subtitle: l.soundEffectsHint,
      value: s.soundEffects,
      onChanged: (v) async {
        await notifier.update((x) => x.copyWith(soundEffects: v));
        // Lets the learner hear what was turned on.
        if (v) await ref.read(soundServiceProvider).play(Sfx.correct);
      },
    ),
    if (tracks.isNotEmpty) ...[
      SettingsTile(
        icon: Icons.headphones_outlined,
        title: l.studyMusic,
        subtitle: l.studyMusicHint,
        value: s.music,
        onChanged: (v) => notifier.update((x) => x.copyWith(music: v)),
      ),
      if (s.music)
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            Space.lg + 40 + Space.sm,
            0,
            Space.lg,
            Space.sm,
          ),
          child: Row(
            children: [
              Icon(Icons.volume_down, color: context.colors.onSurfaceVariant),
              Expanded(
                child: Slider(
                  value: s.musicVolume,
                  min: 0.05,
                  max: 1,
                  label: l.percentValue((s.musicVolume * 100).round()),
                  semanticFormatterCallback: (v) =>
                      l.percentValue((v * 100).round()),
                  onChanged: (v) =>
                      notifier.update((x) => x.copyWith(musicVolume: v)),
                ),
              ),
              Icon(Icons.volume_up, color: context.colors.onSurfaceVariant),
            ],
          ),
        ),
    ],
  ];
}
