import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../state/account_providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Lessons downloaded from the server. Phase 2 restyles this screen; the
/// data is already offline.
class CoursesScreen extends ConsumerWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    return Scaffold(
      appBar: AppBar(title: Text(l.coursesTitle)),
      body: courses.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(Space.xl),
                child: Text(
                  l.coursesEmpty,
                  textAlign: TextAlign.center,
                  style: context.text.bodyLarge,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(Space.page),
              itemCount: courses.length,
              separatorBuilder: (_, _) => const SizedBox(height: Space.sm),
              itemBuilder: (context, i) {
                final c = courses[i];
                return AppCard(
                  onTap: () => context.push('/courses/${c.id}'),
                  child: Row(
                    children: [
                      Icon(
                        c.skill?.icon ?? Icons.school_outlined,
                        color: context.brand.royal,
                      ),
                      const SizedBox(width: Space.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c.title, style: context.text.titleMedium),
                            if (c.summary.isNotEmpty)
                              Text(c.summary, style: context.text.bodySmall),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class CourseScreen extends ConsumerWidget {
  const CourseScreen({super.key, required this.courseId});
  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final course = ref.watch(courseByIdProvider(courseId));
    return Scaffold(
      appBar: AppBar(),
      body: switch (course) {
        AsyncData(value: final c?) => ListView(
          padding: const EdgeInsets.all(Space.page),
          children: [
            if (c.skill != null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Pill.royal(
                  context,
                  c.skill!.label(l),
                  icon: c.skill!.icon,
                ),
              ),
            const SizedBox(height: Space.md),
            Text(c.title, style: context.text.headlineSmall),
            if (c.summary.isNotEmpty) ...[
              const SizedBox(height: Space.sm),
              Text(
                c.summary,
                style: context.text.bodyLarge?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: Space.lg),
            for (final paragraph in c.body.split(RegExp(r'\n\s*\n')))
              Padding(
                padding: const EdgeInsets.only(bottom: Space.md),
                child: SelectableText(
                  paragraph.trim(),
                  style: context.text.bodyLarge,
                ),
              ),
          ],
        ),
        AsyncData() => Center(child: Text(l.loadError)),
        _ => const CenteredLoader(),
      },
    );
  }
}
