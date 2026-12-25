import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/revision_plan.dart';
import '../section/section_plan.dart';
import '../../state/account_providers.dart';
import '../../state/providers.dart';
import '../../ui/hero_panel.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/tab_kit.dart';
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

/// Practice: one exercise recommended for today, then the four skills.
/// A skill opens a sheet with its exercises, so the page stays short.
class PracticeHubScreen extends ConsumerWidget {
  const PracticeHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final mode = ref.watch(practiceModeProvider);
    final levels = ref.watch(levelsProvider).value ?? const <Skill, int>{};
    return Scaffold(
      appBar: tabAppBar(context, l.practiceTitle),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.sm,
          Space.page,
          Space.xl,
        ),
        children: [
          const Reveal(child: _ForYouHero()),
          const SizedBox(height: Space.xl),
          Reveal(index: 1, child: _ModeSwitch(mode: mode)),
          const SizedBox(height: Space.lg),
          Reveal(
            index: 2,
            child: _SkillGrid(levels: levels, mode: mode),
          ),
          const SizedBox(height: Space.lg),
          const Reveal(index: 3, child: _CoursesCard()),
        ],
      ),
    );
  }
}

/// Today's exercise from the program: the plan day's skill and activity,
/// with the exercise of that skill practised least recently.
class _ForYouHero extends ConsumerWidget {
  const _ForYouHero();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final plan = ref.watch(planProvider).value ?? const <RevisionDay>[];
    final bands = ref.watch(bandsProvider);
    final sessions =
        ref.watch(sessionsProvider).value ?? const <SessionRecord>[];
    final day = RevisionPlanner.today(plan);
    final skill = day?.skill ?? _weakest(bands);
    final focus = day?.focus ?? RevisionFocus.guidedPractice;
    final timed = focus == RevisionFocus.timedSection;
    final type = recommendedTask(skill, focus, sessions);
    final section = SectionPlan.forSkill(skill);
    final soft = Colors.white.withValues(alpha: 0.8);

    void start() {
      Haptics.confirm();
      context.push(
        timed
            ? '/section/${skill.name}'
            : '/task/${type.name}?mode=${PracticeMode.guided.name}',
      );
    }

    return Pressable(
      scale: 0.985,
      child: HeroPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l.practiceForYou,
                style: context.text.labelLarge?.copyWith(color: soft),
              ),
            ),
            const SizedBox(height: Space.md),
            Row(
              children: [
                Icon(skill.icon, size: 18),
                const SizedBox(width: Space.xs),
                Flexible(
                  child: Text(
                    '${skill.label(l)} • ${focusLabel(l, focus)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xs),
            Text(
              timed ? l.sectionBand(skill.label(l)) : type.officialName,
              style: context.text.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: Space.xs),
            Text(
              timed
                  ? l.sectionLength(section.minutes, section.taskCount)
                  : type.description(l),
              style: context.text.bodyMedium?.copyWith(color: soft),
            ),
            const SizedBox(height: Space.lg),
            FilledButton.icon(
              style: HeroPanel.button(context),
              onPressed: start,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l.actionStart),
            ),
          ],
        ),
      ),
    );
  }

  static Skill _weakest(Map<Skill, double> bands) {
    if (bands.isEmpty) return Skill.reading;
    return Skill.values.reduce(
      (a, b) => (bands[b] ?? 6) < (bands[a] ?? 6) ? b : a,
    );
  }
}

/// The exercise of [skill] that suits the plan's [focus]: a coached task
/// for "AI-coached task", another one otherwise, and among them the one
/// practised least recently (never practised first).
TaskType recommendedTask(
  Skill skill,
  String focus,
  List<SessionRecord> sessions,
) {
  final all = TaskType.of(skill);
  final coached = all.where((t) => t.isCoached).toList();
  final plain = all.where((t) => !t.isCoached).toList();
  final pool = focus == RevisionFocus.coachTask
      ? (coached.isEmpty ? all : coached)
      : (plain.isEmpty ? all : plain);
  // Sessions come newest first: the first one seen is the latest.
  final last = <TaskType, DateTime>{};
  for (final s in sessions) {
    last.putIfAbsent(s.type, () => s.createdAt);
  }
  var best = pool.first;
  for (final t in pool.skip(1)) {
    final a = last[best];
    final b = last[t];
    if (a != null && (b == null || b.isBefore(a))) best = t;
  }
  return best;
}

class _ModeSwitch extends ConsumerWidget {
  const _ModeSwitch({required this.mode});
  final PracticeMode mode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
          onSelectionChanged: (s) {
            Haptics.select();
            ref.read(practiceModeProvider.notifier).set(s.first);
          },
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
        AnimatedSwitcher(
          duration: Motion.of(context, Motion.stateChange),
          child: Text(
            mode == PracticeMode.guided ? l.guidedHelp : l.timedHelp,
            key: ValueKey(mode),
            style: context.text.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

/// The four skills, two by two.
class _SkillGrid extends StatelessWidget {
  const _SkillGrid({required this.levels, required this.mode});
  final Map<Skill, int> levels;
  final PracticeMode mode;

  @override
  Widget build(BuildContext context) {
    Widget tile(Skill s) => Expanded(
      child: _SkillTile(skill: s, level: levels[s] ?? 1, mode: mode),
    );
    return Column(
      children: [
        for (var i = 0; i < Skill.values.length; i += 2) ...[
          if (i > 0) const SizedBox(height: Space.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                tile(Skill.values[i]),
                const SizedBox(width: Space.md),
                tile(Skill.values[i + 1]),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _SkillTile extends StatelessWidget {
  const _SkillTile({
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
    final coached = TaskType.of(skill).any((t) => t.isCoached);
    return Pressable(
      child: AppCard(
        key: ValueKey('skill-${skill.name}'),
        onTap: () {
          Haptics.select();
          showSkillSheet(context, skill: skill, level: level, mode: mode);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconTile(icon: skill.icon),
                const Spacer(),
                if (coached)
                  Tooltip(
                    message: l.coachBadge,
                    child: Icon(
                      Icons.auto_awesome,
                      size: 18,
                      color: context.brand.amber,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Space.md),
            Text(
              skill.label(l),
              style: context.text.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              l.levelOutOf5(level),
              style: figures(
                context.text.bodySmall,
                color: context.colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: Space.sm),
            _LevelPips(level: level),
          ],
        ),
      ),
    );
  }
}

/// Five segments, the first [level] filled.
class _LevelPips extends StatelessWidget {
  const _LevelPips({required this.level});
  final int level;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var i = 1; i <= 5; i++)
        Expanded(
          child: AnimatedContainer(
            duration: Motion.of(context, Motion.surfaceEnter),
            height: 6,
            margin: const EdgeInsetsDirectional.only(end: 3),
            decoration: BoxDecoration(
              color: i <= level
                  ? context.brand.royal
                  : context.colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
    ],
  );
}

/// The exercises of one skill, and in timed mode its full section.
Future<void> showSkillSheet(
  BuildContext context, {
  required Skill skill,
  required int level,
  required PracticeMode mode,
}) {
  final l = context.l10n;
  final section = SectionPlan.forSkill(skill);
  // Above the tab bar, so that the whole list shows.
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) {
      void open(String location) {
        Navigator.pop(sheet);
        context.push(location);
      }

      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheet).height * 0.85,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: Space.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.page,
                    0,
                    Space.page,
                    Space.sm,
                  ),
                  child: Row(
                    children: [
                      IconTile(icon: skill.icon),
                      const SizedBox(width: Space.md),
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(
                            skill.label(l),
                            style: sheet.text.titleLarge,
                          ),
                        ),
                      ),
                      Pill(label: l.levelOutOf5(level), outlined: true),
                      const SizedBox(width: Space.xs),
                      Pill.royal(sheet, l.adaptive),
                    ],
                  ),
                ),
                if (mode == PracticeMode.timed)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.page,
                      Space.sm,
                      Space.page,
                      Space.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l.sectionLength(section.minutes, section.taskCount),
                          style: sheet.text.bodySmall,
                        ),
                        const SizedBox(height: Space.sm),
                        FilledButton.icon(
                          onPressed: () => open('/section/${skill.name}'),
                          icon: const Icon(Icons.timer_outlined, size: 20),
                          label: Text(l.startSection(skill.label(l))),
                        ),
                      ],
                    ),
                  ),
                for (final type in TaskType.of(skill))
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: Space.page,
                    ),
                    title: Text(
                      type.officialName,
                      style: sheet.text.titleMedium,
                    ),
                    subtitle: Text(type.description(l)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (type.isCoached)
                          Pill.amber(
                            sheet,
                            l.coachBadge,
                            icon: Icons.auto_awesome,
                          ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                    onTap: () => open('/task/${type.name}?mode=${mode.name}'),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Entry to the lessons downloaded from the server.
class _CoursesCard extends ConsumerWidget {
  const _CoursesCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final count = ref.watch(coursesProvider).value?.length ?? 0;
    return Pressable(
      child: AppCard(
        onTap: () => context.push('/courses'),
        child: Row(
          children: [
            const IconTile(icon: Icons.local_library_outlined),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.coursesEntry, style: context.text.titleMedium),
                  Text(
                    l.coursesEntryCount(count),
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
