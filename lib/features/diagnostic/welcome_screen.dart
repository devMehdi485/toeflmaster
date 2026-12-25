import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/diagnostic_draft.dart';
import '../../state/providers.dart';
import '../../ui/brand.dart';
import '../../ui/hero_panel.dart';
import '../../ui/labels.dart';
import '../../ui/language_picker.dart';
import '../../ui/motion.dart';
import '../../ui/theme.dart';
import 'diagnostic_plan.dart';

/// First launch: name, language and the level test, which must be finished
/// before anything else opens. When a test was started, this screen offers
/// to pick it up where the learner left it.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  // Set in initState: in resume mode the field is never shown, and a lazy
  // controller would first read the provider in dispose.
  late final TextEditingController _name;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: ref.read(settingsProvider).userName);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    final name = _name.text.trim();
    if (name.isNotEmpty) {
      await ref
          .read(settingsProvider.notifier)
          .update((s) => s.copyWith(userName: name));
    }
    if (!mounted) return;
    await Haptics.confirm();
    if (mounted) context.go('/diagnostic');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bank = ref.watch(contentBankProvider).value;
    final draft = ref.watch(diagnosticDraftProvider);
    final total = draft?.steps.length ?? DiagnosticPlan.steps.length;
    final done = draft?.index ?? 0;
    final resuming = draft != null;
    final fullMinutes = bank == null ? 30 : DiagnosticPlan.minutes(bank);
    final minutes = resuming
        ? (fullMinutes * (total - done) / total).ceil().clamp(1, fullMinutes)
        : fullMinutes;
    final muted = context.colors.onSurfaceVariant;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const AppIcon(size: 32),
            const SizedBox(width: Space.sm),
            Flexible(child: Text(l.appTitle, overflow: TextOverflow.ellipsis)),
          ],
        ),
        actions: const [
          LanguageButton(compact: true),
          SizedBox(width: Space.sm),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.lg,
          Space.page,
          Space.xl,
        ),
        children: [
          Reveal(
            child: Text(
              resuming ? l.welcomeBackTitle : l.welcomeTitle,
              style: context.text.displayMedium,
            ),
          ),
          const SizedBox(height: Space.sm),
          Reveal(
            index: 1,
            child: Text(
              resuming ? l.diagnosticResumeBody : l.welcomeBody,
              style: context.text.bodyLarge?.copyWith(color: muted),
            ),
          ),
          const SizedBox(height: Space.xl),
          if (!resuming) ...[
            Reveal(
              index: 2,
              child: TextField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.givenName],
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(labelText: l.yourName),
              ),
            ),
            const SizedBox(height: Space.xl),
          ],
          Reveal(
            index: 3,
            child: Pressable(
              child: HeroPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.timer_outlined, size: 18),
                        const SizedBox(width: Space.xs),
                        Text(
                          l.minutesAbout(minutes),
                          style: figures(
                            context.text.labelLarge,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    Text(
                      l.levelTestTitle,
                      style: context.text.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      l.diagnosticCardBody,
                      style: context.text.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(height: Space.lg),
                    _StepDots(done: done, total: total),
                    if (resuming) ...[
                      const SizedBox(height: Space.sm),
                      Text(
                        l.diagnosticProgress(done, total),
                        style: figures(
                          context.text.labelLarge,
                          color: Colors.white,
                        ),
                      ),
                    ],
                    const SizedBox(height: Space.lg),
                    FilledButton.icon(
                      style: HeroPanel.button(context),
                      onPressed: _start,
                      icon: Icon(
                        resuming
                            ? Icons.play_circle_outline_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(
                        resuming ? l.diagnosticResume : l.levelTestStart,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: Space.xl),
          for (final (i, (icon, text)) in [
            (Icons.insights_outlined, l.welcomeWhyLevel),
            (Icons.route_outlined, l.welcomeWhyProgram),
            (Icons.shuffle_rounded, l.welcomeWhyUnique),
          ].indexed)
            Reveal(
              index: 4 + i,
              child: Padding(
                padding: const EdgeInsets.only(bottom: Space.md),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: context.brand.royalTint,
                        borderRadius: BorderRadius.circular(Radii.md),
                      ),
                      child: Icon(icon, size: 22, color: context.brand.royal),
                    ),
                    const SizedBox(width: Space.md),
                    Expanded(child: Text(text, style: context.text.bodyLarge)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: Space.lg),
          Text(l.trademark, style: context.text.bodySmall),
        ],
      ),
    );
  }
}

/// One dot per exercise of the test: done ones filled, the next one ringed.
class _StepDots extends StatelessWidget {
  const _StepDots({required this.done, required this.total});
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var i = 0; i < total; i++) ...[
        if (i > 0) const SizedBox(width: 6),
        Expanded(
          child: AnimatedContainer(
            duration: Motion.of(context, Motion.surfaceEnter),
            height: 6,
            decoration: BoxDecoration(
              color: i < done
                  ? LogoGeometry.gold
                  : Colors.white.withValues(alpha: i == done ? 0.7 : 0.25),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ],
    ],
  );
}
