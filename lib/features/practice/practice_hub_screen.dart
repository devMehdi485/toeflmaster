import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../section/section_plan.dart';
import '../../state/account_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

final practiceModeProvider = NotifierProvider<_ModeNotifier, PracticeMode>(
  _ModeNotifier.new,
);

class _ModeNotifier extends Notifier<PracticeMode> {
  @override
  PracticeMode build() => PracticeMode.guided;
  void set(PracticeMode m) => state = m;
}

class PracticeHubScreen extends ConsumerWidget {
  const PracticeHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final mode = ref.watch(practiceModeProvider);
    final levels = ref.watch(levelsProvider).value ?? const <Skill, int>{};
    return Scaffold(
      appBar: AppBar(title: Text(l.practiceTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          Text(
            l.practiceSubtitle,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.md),
          SegmentedButton<PracticeMode>(
            segments: [
              ButtonSegment(
                value: PracticeMode.guided,
                label: Text(l.modeGuided),
                icon: const Icon(Icons.lightbulb_outline),
              ),
              ButtonSegment(
                value: PracticeMode.timed,
                label: Text(l.modeTimed),
                icon: const Icon(Icons.timer_outlined),
              ),
            ],
            selected: {mode},
            showSelectedIcon: false,
            onSelectionChanged: (s) =>
                ref.read(practiceModeProvider.notifier).set(s.first),
            style: SegmentedButton.styleFrom(
              selectedBackgroundColor: context.brand.royal,
              selectedForegroundColor:
                  context.theme.brightness == Brightness.light
                  ? Brand.onRoyal
                  : context.colors.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Radii.md),
              ),
            ),
          ),
          const SizedBox(height: Space.sm),
          Text(
            mode == PracticeMode.guided ? l.guidedHelp : l.timedHelp,
            style: context.text.bodySmall,
          ),
          const SizedBox(height: Space.lg),
          for (final skill in Skill.values) ...[
            _SkillCard(skill: skill, level: levels[skill] ?? 1, mode: mode),
            const SizedBox(height: Space.md),
          ],
          const _CoursesCard(),
        ],
      ),
    );
  }
}

/// Entry to the lessons downloaded from the server.
class _CoursesCard extends ConsumerWidget {
  const _CoursesCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final count = ref.watch(coursesProvider).value?.length ?? 0;
    return AppCard(
      onTap: () => context.push('/courses'),
      child: Row(
        children: [
          Icon(Icons.local_library_outlined, color: context.brand.royal),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.coursesEntry, style: context.text.titleMedium),
                Text(l.coursesEntryCount(count), style: context.text.bodySmall),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({
    required this.skill,
    required this.level,
    required this.mode,
  });
  final Skill skill;
  final int level;
  final PracticeMode mode;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final plan = SectionPlan.forSkill(skill);
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.lg,
              Space.lg,
              Space.sm,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: context.brand.royalTint,
                    borderRadius: BorderRadius.circular(Radii.md),
                  ),
                  child: Icon(skill.icon, color: context.brand.royal),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Text(skill.label(l), style: context.text.titleLarge),
                ),
                Pill(label: l.levelOutOf5(level), outlined: true, mono: true),
                const SizedBox(width: Space.xs),
                Pill.royal(context, l.adaptive),
              ],
            ),
          ),
          if (mode == PracticeMode.timed)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l.sectionLength(plan.minutes, plan.taskCount),
                    style: context.text.bodySmall,
                  ),
                  const SizedBox(height: Space.sm),
                  FilledButton.icon(
                    onPressed: () => context.push('/section/${skill.name}'),
                    icon: const Icon(Icons.timer_outlined, size: 20),
                    label: Text(l.startSection(skill.label(l))),
                  ),
                ],
              ),
            ),
          for (final type in TaskType.of(skill))
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: Space.lg),
              title: Text(type.officialName, style: context.text.titleMedium),
              subtitle: Text(type.description(l)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (type.isCoached)
                    Pill.amber(context, l.coachBadge, icon: Icons.auto_awesome),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () => context.push('/task/${type.name}?mode=${mode.name}'),
            ),
          const SizedBox(height: Space.sm),
        ],
      ),
    );
  }
}
