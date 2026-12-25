import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/brand.dart';
import '../../ui/language_picker.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'diagnostic_plan.dart';

/// First launch: name, language, the free diagnostic and the plans.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  late final _name = TextEditingController(
    text: ref.read(settingsProvider).userName,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _complete(String route) async {
    await ref
        .read(settingsProvider.notifier)
        .update(
          (s) => s.copyWith(userName: _name.text.trim(), onboardingDone: true),
        );
    if (!mounted) return;
    context.go('/');
    if (route != '/') context.push(route);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bank = ref.watch(contentBankProvider).value;
    final minutes = bank == null ? 30 : DiagnosticPlan.minutes(bank);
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
        padding: const EdgeInsets.all(Space.page),
        children: [
          Text(l.welcomeTitle, style: context.text.displayMedium),
          const SizedBox(height: Space.sm),
          Text(
            l.welcomeBody,
            style: context.text.bodyLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.lg),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.givenName],
            decoration: InputDecoration(labelText: l.yourName),
          ),
          const SizedBox(height: Space.lg),
          AppCard(
            highlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Pill.royal(
                    context,
                    l.diagnosticKicker(minutes),
                    icon: Icons.timer_outlined,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(l.diagnosticCardTitle, style: context.text.headlineMedium),
                const SizedBox(height: Space.xs),
                Text(l.diagnosticCardBody, style: context.text.bodyMedium),
                const SizedBox(height: Space.lg),
                FilledButton.icon(
                  onPressed: () => _complete('/diagnostic'),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l.startFreeTest),
                ),
                const SizedBox(height: Space.xs),
                TextButton(
                  onPressed: () => _complete('/'),
                  child: Text(l.skipForNow),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          SectionTitle(l.plansTitle),
          const SizedBox(height: Space.md),
          _PlanCard(
            name: l.planFreeName,
            price: l.planFreePrice,
            features: [
              l.planFreeFeature1,
              l.planFreeFeature2,
              l.planFreeFeature3,
            ],
            badge: Pill.success(context, l.currentPlan),
          ),
          const SizedBox(height: Space.md),
          _PlanCard(
            name: l.planPassName,
            price: l.planPassPrice,
            subtitle: l.planPassDuration,
            features: [
              l.planPassFeature1,
              l.planPassFeature2,
              l.planPassFeature3,
            ],
            badge: Pill.royal(context, l.mostPopular),
            highlighted: true,
            action: OutlinedButton(onPressed: null, child: Text(l.comingSoon)),
          ),
          const SizedBox(height: Space.lg),
          Text(l.trademark, style: context.text.bodySmall),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.name,
    required this.price,
    required this.features,
    required this.badge,
    this.subtitle,
    this.highlighted = false,
    this.action,
  });

  final String name;
  final String price;
  final String? subtitle;
  final List<String> features;
  final Widget badge;
  final bool highlighted;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      highlighted: highlighted,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(name, style: context.text.titleLarge)),
              badge,
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(
            price,
            style: monoStyle(context, size: 18, color: context.brand.royal),
          ),
          if (subtitle != null) Text(subtitle!, style: context.text.bodySmall),
          const SizedBox(height: Space.md),
          for (final f in features)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.sm),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: context.brand.success,
                  ),
                  const SizedBox(width: Space.sm),
                  Expanded(child: Text(f, style: context.text.bodyMedium)),
                ],
              ),
            ),
          if (action != null) ...[const SizedBox(height: Space.sm), action!],
        ],
      ),
    );
  }
}
