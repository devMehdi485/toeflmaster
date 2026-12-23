import 'package:material_ui/material_ui.dart';

import '../domain/gamification.dart';
import '../l10n/app_localizations.dart';
import 'brand.dart';
import 'labels.dart';
import 'theme.dart';

/// Names and descriptions of the mastery tiers and badges.
extension TierLabel on MasteryTier {
  String label(AppLocalizations l) => switch (this) {
    MasteryTier.foundations => l.tierFoundations,
    MasteryTier.intermediate => l.tierIntermediate,
    MasteryTier.advanced => l.tierAdvanced,
    MasteryTier.expert => l.tierExpert,
    MasteryTier.mastery => l.tierMastery,
  };
}

extension BadgeLabel on BadgeId {
  String title(AppLocalizations l) => switch (this) {
    BadgeId.firstSteps => l.badgeFirstSteps,
    BadgeId.diagnostic => l.badgeDiagnostic,
    BadgeId.allSkills => l.badgeAllSkills,
    BadgeId.streak3 => l.badgeStreak(3),
    BadgeId.streak7 => l.badgeStreak(7),
    BadgeId.streak30 => l.badgeStreak(30),
    BadgeId.flawless => l.badgeFlawless,
    BadgeId.coached10 => l.badgeCoached,
    BadgeId.xp1000 => l.badgeXp(1000),
    BadgeId.xp5000 => l.badgeXp(5000),
    BadgeId.advanced => l.badgeAdvanced,
    BadgeId.mastery => l.badgeMastery,
    BadgeId.band4 => l.badgeBand('4.0'),
    BadgeId.band5 => l.badgeBand('5.0'),
    BadgeId.goal7 => l.badgeGoal,
  };

  String description(AppLocalizations l) => switch (this) {
    BadgeId.firstSteps => l.badgeFirstStepsHint,
    BadgeId.diagnostic => l.badgeDiagnosticHint,
    BadgeId.allSkills => l.badgeAllSkillsHint,
    BadgeId.streak3 => l.badgeStreakHint(3),
    BadgeId.streak7 => l.badgeStreakHint(7),
    BadgeId.streak30 => l.badgeStreakHint(30),
    BadgeId.flawless => l.badgeFlawlessHint,
    BadgeId.coached10 => l.badgeCoachedHint,
    BadgeId.xp1000 => l.badgeXpHint(1000),
    BadgeId.xp5000 => l.badgeXpHint(5000),
    BadgeId.advanced => l.badgeAdvancedHint,
    BadgeId.mastery => l.badgeMasteryHint,
    BadgeId.band4 => l.badgeBandHint('4.0'),
    BadgeId.band5 => l.badgeBandHint('5.0'),
    BadgeId.goal7 => l.badgeGoalHint,
  };

  /// A figure on the medal, or null for an icon.
  String? get figure => switch (this) {
    BadgeId.streak3 => '3',
    BadgeId.streak7 => '7',
    BadgeId.streak30 => '30',
    BadgeId.xp1000 => '1K',
    BadgeId.xp5000 => '5K',
    BadgeId.band4 => '4.0',
    BadgeId.band5 => '5.0',
    _ => null,
  };

  IconData get icon => switch (this) {
    BadgeId.firstSteps => Icons.flag_outlined,
    BadgeId.diagnostic => Icons.explore_outlined,
    BadgeId.allSkills => Icons.grid_view_rounded,
    BadgeId.flawless => Icons.verified_outlined,
    BadgeId.coached10 => Icons.rate_review_outlined,
    BadgeId.advanced => Icons.trending_up,
    BadgeId.mastery => Icons.workspace_premium_outlined,
    BadgeId.goal7 => Icons.track_changes,
    _ => Icons.local_fire_department_outlined,
  };
}

/// A badge as a medal: indigo with a thin gold ring when earned, a grey
/// outline while locked.
class BadgeMedal extends StatelessWidget {
  const BadgeMedal({
    super.key,
    required this.badge,
    required this.earned,
    this.size = 64,
  });
  final BadgeId badge;
  final bool earned;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fg = earned ? Colors.white : context.colors.onSurfaceVariant;
    final figure = badge.figure;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _MedalPainter(
          earned: earned,
          locked: context.colors.surfaceContainerHigh,
          outline: context.colors.outlineVariant,
        ),
        child: Center(
          child: figure != null
              ? Text(
                  figure,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontFamily: 'Jost',
                    fontWeight: FontWeight.w700,
                    fontSize: size * (figure.length > 2 ? 0.26 : 0.34),
                    color: fg,
                    height: 1,
                  ),
                )
              : Icon(badge.icon, size: size * 0.42, color: fg),
        ),
      ),
    );
  }
}

class _MedalPainter extends CustomPainter {
  const _MedalPainter({
    required this.earned,
    required this.locked,
    required this.outline,
  });
  final bool earned;
  final Color locked;
  final Color outline;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    final disc = Rect.fromCircle(center: c, radius: r);
    if (!earned) {
      canvas.drawCircle(c, r, Paint()..color = locked);
      canvas.drawCircle(
        c,
        r * 0.84,
        Paint()
          ..color = outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
      return;
    }
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5B55E8), LogoGeometry.indigo, Color(0xFF2E2A8F)],
        ).createShader(disc),
    );
    canvas.drawCircle(
      c,
      r * 0.86,
      Paint()
        ..color = LogoGeometry.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.05,
    );
    canvas.drawCircle(
      c,
      r * 0.76,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    // A soft sheen on the upper left.
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r * 0.93),
      3.6,
      1.3,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = r * 0.06,
    );
  }

  @override
  bool shouldRepaint(_MedalPainter old) =>
      old.earned != earned || old.locked != locked || old.outline != outline;
}

/// A mastery tier: its name and five pips, the reached ones filled.
class TierPips extends StatelessWidget {
  const TierPips({super.key, required this.tier, this.progress});
  final MasteryTier tier;

  /// Share of the way to the next tier, drawn in the next pip.
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      label: l.tierSemantics(tier.label(l), tier.index + 1),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              tier.label(l),
              style: context.text.labelMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final t in MasteryTier.values)
                  Flexible(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 14),
                      height: 4,
                      margin: const EdgeInsetsDirectional.only(end: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: context.colors.surfaceContainerHigh,
                      ),
                      clipBehavior: Clip.antiAlias,
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: t.index <= tier.index
                            ? 1
                            : t.index == tier.index + 1
                            ? (progress ?? 0).clamp(0.0, 1.0)
                            : 0,
                        child: ColoredBox(
                          color: t.index <= tier.index
                              ? context.brand.royal
                              : context.brand.royal.withValues(alpha: 0.45),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
