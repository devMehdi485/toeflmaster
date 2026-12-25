import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/settings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../services/sound_service.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';

/// "Flash", "Standard" or "Complete", for 10, 30 or 60 minutes.
String sessionFormat(AppLocalizations l, int minutes) => switch (minutes) {
  <= 10 => l.sessionFlash,
  <= 30 => l.sessionStandard,
  _ => l.sessionFull,
};

String sessionFormatHint(AppLocalizations l, int minutes) => switch (minutes) {
  <= 10 => l.sessionFlashHint,
  <= 30 => l.sessionStandardHint,
  _ => l.sessionFullHint,
};

/// "10 min", "30 min", "1 h".
String durationLabel(AppLocalizations l, int minutes) =>
    minutes % 60 == 0 ? l.hoursShort(minutes ~/ 60) : l.minutesShort(minutes);

/// Asks how much time the learner has (the last choice is preselected),
/// then opens the daily session.
Future<void> showSessionSheet(BuildContext context, WidgetRef ref) async {
  final minutes = await showModalBottomSheet<int>(
    context: context,
    useRootNavigator: true,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => const _SessionSheet(),
  );
  if (minutes == null || !context.mounted) return;
  await ref
      .read(settingsProvider.notifier)
      .update((s) => s.copyWith(sessionMinutes: minutes));
  if (context.mounted) await context.push('/session?minutes=$minutes');
}

class _SessionSheet extends ConsumerStatefulWidget {
  const _SessionSheet();

  @override
  ConsumerState<_SessionSheet> createState() => _SessionSheetState();
}

class _SessionSheetState extends ConsumerState<_SessionSheet> {
  late int _minutes = ref.read(settingsProvider).sessionMinutes;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final countdown = ref.watch(examCountdownProvider);
    final intensive = ref.watch(intensiveModeProvider);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          Space.page,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(l.sessionSheetTitle, style: context.text.titleLarge),
            ),
            const SizedBox(height: Space.xs),
            Text(
              l.sessionSheetHint,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: Space.lg),
            for (final m in SettingsRepository.sessionChoices) ...[
              _Choice(
                minutes: m,
                selected: m == _minutes,
                onTap: () {
                  HapticFeedback.selectionClick();
                  ref.read(soundServiceProvider).play(Sfx.select);
                  setState(() => _minutes = m);
                },
              ),
              const SizedBox(height: Space.sm),
            ],
            if (countdown != null && intensive) ...[
              const SizedBox(height: Space.xs),
              Row(
                children: [
                  Icon(Icons.event, size: 18, color: context.brand.amber),
                  const SizedBox(width: Space.sm),
                  Expanded(
                    child: Text(
                      '${l.examIn(countdown)} • ${l.intensiveNote}',
                      style: context.text.bodySmall?.copyWith(
                        color: context.brand.amber,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: Space.lg),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pop(_minutes),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l.actionStart),
            ),
          ],
        ),
      ),
    );
  }
}

/// One duration, as a selectable card.
class _Choice extends StatelessWidget {
  const _Choice({
    required this.minutes,
    required this.selected,
    required this.onTap,
  });
  final int minutes;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: AnimatedContainer(
        duration: Motion.of(context, Motion.stateChange),
        decoration: BoxDecoration(
          color: selected
              ? context.brand.royalTint
              : context.colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(Radii.md),
          border: Border.all(
            color: selected ? context.brand.royal : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.md),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.md,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        durationLabel(l, minutes),
                        maxLines: 1,
                        style: figures(
                          context.text.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          color: selected
                              ? context.brand.royal
                              : context.colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sessionFormat(l, minutes),
                          style: context.text.titleMedium,
                        ),
                        Text(
                          sessionFormatHint(l, minutes),
                          style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.sm),
                  Icon(
                    selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: selected
                        ? context.brand.royal
                        : context.colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
