import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/gamification.dart';
import '../../router.dart';
import '../../services/sound_service.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../ui/analysis_banner.dart';
import '../../ui/brand.dart';
import '../../ui/labels.dart';
import '../../ui/rewards_widgets.dart';
import '../../ui/theme.dart';

/// Celebrates what the learner just earned (a level, a mastery tier, a
/// badge, the daily goal), one at a time, with a sound. Never during a
/// task, the diagnostic, a section or a session: it waits until the
/// learner leaves it.
class RewardsHost extends ConsumerStatefulWidget {
  const RewardsHost({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<RewardsHost> createState() => _RewardsHostState();
}

class _RewardsHostState extends ConsumerState<RewardsHost> {
  GoRouter? _router;
  bool _showing = false;

  @override
  void initState() {
    super.initState();
    final router = ref.read(routerProvider);
    router.routerDelegate.addListener(_maybeShow);
    _router = router;
  }

  @override
  void dispose() {
    _router?.routerDelegate.removeListener(_maybeShow);
    super.dispose();
  }

  String get _path {
    try {
      return _router!.routerDelegate.currentConfiguration.last.matchedLocation;
    } on Object {
      return '';
    }
  }

  /// Shows what is queued, a moment after the screen has settled (the
  /// result screen's own sound and animation come first).
  void _maybeShow() {
    if (_showing || !mounted) return;
    if (ref.read(rewardsProvider).isEmpty) return;
    _showing = true;
    Future<void>.delayed(const Duration(milliseconds: 900), _show);
  }

  void _show() {
    final queue = ref.read(rewardsProvider);
    final navigator = _router?.routerDelegate.navigatorKey.currentContext;
    if (!mounted ||
        queue.isEmpty ||
        navigator == null ||
        AnalysisBannerHost.isFocusRoute(_path)) {
      _showing = false;
      return;
    }
    final rewards = [...queue]..sort((a, b) => a.rank.compareTo(b.rank));
    final hero = rewards.first;
    unawaited(
      ref.read(soundServiceProvider).play(switch (hero) {
        LevelReward() || TierReward() => Sfx.levelUp,
        BadgeReward() => Sfx.badge,
        GoalReward() => Sfx.goalDone,
      }),
    );
    HapticFeedback.mediumImpact();
    ref.read(rewardsProvider.notifier).shown(queue.length);
    showModalBottomSheet<void>(
      context: navigator,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) =>
          CelebrationSheet(reward: hero, others: rewards.sublist(1)),
    ).whenComplete(() {
      _showing = false;
      if (mounted) _maybeShow();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(rewardsProvider, (_, queue) {
      if (queue.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _maybeShow());
      }
    });
    return widget.child;
  }
}

/// One reward: its emblem rising in a burst of light, a title, a sentence.
class CelebrationSheet extends StatefulWidget {
  const CelebrationSheet({
    super.key,
    required this.reward,
    this.others = const [],
  });
  final Reward reward;

  /// Earned at the same time, listed under the main one.
  final List<Reward> others;

  @override
  State<CelebrationSheet> createState() => _CelebrationSheetState();
}

class _CelebrationSheetState extends State<CelebrationSheet>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void initState() {
    super.initState();
    final reduce = WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations;
    reduce ? _c.value = 1 : _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (title, body, emblem) = switch (widget.reward) {
      LevelReward(:final level) => (
        l.rewardLevelTitle(level),
        l.rewardLevelBody,
        _LevelEmblem(level: level),
      ),
      TierReward(:final skill, :final tier) => (
        l.rewardTierTitle(tier.label(l)),
        l.rewardTierBody(skill.label(l)),
        _TierEmblem(tier: tier),
      ),
      BadgeReward(:final badge) => (
        badge.title(l),
        badge.description(l),
        BadgeMedal(badge: badge, earned: true, size: 96),
      ),
      GoalReward(:final xp) => (
        l.goalReached,
        l.rewardGoalBody(xp),
        const _GoalEmblem(),
      ),
    };
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          Space.page,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 150,
              child: AnimatedBuilder(
                animation: _c,
                builder: (_, child) {
                  final rise = Curves.elasticOut.transform(
                    (_c.value / 0.7).clamp(0.0, 1.0),
                  );
                  return CustomPaint(
                    painter: _GlowPainter(_c.value),
                    child: Center(
                      child: Transform.scale(
                        scale: 0.4 + 0.6 * rise,
                        child: child,
                      ),
                    ),
                  );
                },
                child: emblem,
              ),
            ),
            const SizedBox(height: Space.md),
            Semantics(
              header: true,
              liveRegion: true,
              child: Text(
                title,
                style: context.text.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: Space.sm),
            Text(
              body,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (widget.others.isNotEmpty) ...[
              const SizedBox(height: Space.lg),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l.rewardAlso,
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: Space.sm),
              for (final r in widget.others) _OtherReward(reward: r),
            ],
            const SizedBox(height: Space.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l.actionContinue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A soft burst behind the emblem: a gold glow and two light streaks that
/// fade, like the logo's.
/// A reward listed under the main one.
class _OtherReward extends StatelessWidget {
  const _OtherReward({required this.reward});
  final Reward reward;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (icon, title) = switch (reward) {
      LevelReward(:final level) => (
        const _Disc(
          size: 40,
          child: Icon(Icons.trending_up, color: Colors.white, size: 20),
        ),
        l.rewardLevelTitle(level),
      ),
      TierReward(:final skill, :final tier) => (
        const _Disc(
          size: 40,
          child: Icon(Icons.stacked_bar_chart, color: Colors.white, size: 20),
        ),
        '${skill.label(l)} • ${tier.label(l)}',
      ),
      BadgeReward(:final badge) => (
        BadgeMedal(badge: badge, earned: true, size: 40),
        badge.title(l),
      ),
      GoalReward() => (
        const _Disc(
          size: 40,
          child: Icon(Icons.check_rounded, color: Colors.white, size: 20),
        ),
        l.goalReached,
      ),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: Row(
        children: [
          icon,
          const SizedBox(width: Space.md),
          Expanded(child: Text(title, style: context.text.titleSmall)),
        ],
      ),
    );
  }
}

class _GlowPainter extends CustomPainter {
  const _GlowPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0 || t >= 1) return;
    final c = size.center(Offset.zero);
    final fade = math.pow(1 - t, 1.5).toDouble();
    final r = size.height * (0.3 + 0.6 * Curves.easeOutCubic.transform(t));
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            LogoGeometry.gold.withValues(alpha: 0.35 * fade),
            LogoGeometry.indigo.withValues(alpha: 0.12 * fade),
            LogoGeometry.indigo.withValues(alpha: 0),
          ],
          stops: const [0, 0.45, 1],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    final w = size.width * (0.2 + 0.7 * Curves.easeOutExpo.transform(t));
    final rect = Rect.fromCenter(center: c, width: w, height: 3);
    canvas.drawOval(
      rect,
      Paint()
        ..shader = LinearGradient(
          colors: [
            LogoGeometry.gold.withValues(alpha: 0),
            LogoGeometry.gold.withValues(alpha: 0.7 * fade),
            LogoGeometry.gold.withValues(alpha: 0),
          ],
        ).createShader(rect)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
    );
  }

  @override
  bool shouldRepaint(_GlowPainter old) => old.t != t;
}

class _LevelEmblem extends StatelessWidget {
  const _LevelEmblem({required this.level});
  final int level;

  @override
  Widget build(BuildContext context) => _Disc(
    child: Text(
      '$level',
      textDirection: TextDirection.ltr,
      style: const TextStyle(
        fontFamily: 'Jost',
        fontWeight: FontWeight.w700,
        fontSize: 40,
        color: Colors.white,
        height: 1,
      ),
    ),
  );
}

class _TierEmblem extends StatelessWidget {
  const _TierEmblem({required this.tier});
  final MasteryTier tier;

  @override
  Widget build(BuildContext context) => _Disc(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final t in MasteryTier.values)
          Container(
            width: 7,
            height: 10.0 + 5 * t.index,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: t.index <= tier.index
                  ? LogoGeometry.gold
                  : Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    ),
  );
}

class _GoalEmblem extends StatelessWidget {
  const _GoalEmblem();

  @override
  Widget build(BuildContext context) => const _Disc(
    child: Icon(Icons.check_rounded, color: Colors.white, size: 48),
  );
}

/// The emblem's base: an indigo disc with the gold ring of the medals.
class _Disc extends StatelessWidget {
  const _Disc({required this.child, this.size = 96});
  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF5B55E8), LogoGeometry.indigo, Color(0xFF2E2A8F)],
      ),
      border: Border.all(color: LogoGeometry.gold, width: size / 38),
    ),
    child: child,
  );
}
