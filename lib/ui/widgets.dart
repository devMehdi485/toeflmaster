import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/models.dart';
import 'labels.dart';
import 'theme.dart';

/// White card with a 1 px outline; [highlighted] gives the 2 px royal border.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Space.lg),
    this.highlighted = false,
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool highlighted;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Radii.lg);
    final side = BorderSide(
      color:
          borderColor ??
          (highlighted ? context.brand.royal : context.colors.outlineVariant),
      width: highlighted ? 2 : 1,
    );
    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: radius, side: side),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Card with a tinted header band, as in the coach feedback mockup.
class HeaderCard extends StatelessWidget {
  const HeaderCard({
    super.key,
    required this.icon,
    required this.title,
    required this.accent,
    required this.headerBackground,
    required this.headerForeground,
    required this.child,
    this.action,
  });

  final IconData icon;
  final String title;
  final Color accent;
  final Color headerBackground;
  final Color headerForeground;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.lg),
        side: BorderSide(color: accent),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: headerBackground,
            padding: const EdgeInsets.symmetric(
              horizontal: Space.lg,
              vertical: Space.sm,
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: headerForeground),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: context.text.titleMedium?.copyWith(
                        fontFamily: 'Jost',
                        color: headerForeground,
                      ),
                    ),
                  ),
                ),
                ?action,
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.all(Space.lg), child: child),
        ],
      ),
    );
  }
}

/// Rounded status badge.
/// A label that takes the free space, followed by badges. With large text
/// on a narrow screen, the badges shrink to fit instead of pushing the row
/// past the edge of the screen.
class BadgeRow extends StatelessWidget {
  const BadgeRow({
    super.key,
    required this.label,
    required this.badges,
    this.leading = const [],
    this.maxBadgeShare = 0.6,
  });

  final Widget label;
  final List<Widget> badges;
  final List<Widget> leading;

  /// The largest share of the row the badges may take.
  final double maxBadgeShare;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => Row(
      children: [
        ...leading,
        Expanded(child: label),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: box.maxWidth * maxBadgeShare),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(mainAxisSize: MainAxisSize.min, children: badges),
          ),
        ),
      ],
    ),
  );
}

class Pill extends StatelessWidget {
  const Pill({
    super.key,
    required this.label,
    this.icon,
    this.leading,
    this.background,
    this.foreground,
    this.outlined = false,
    this.mono = false,
  });

  final String label;
  final IconData? icon;

  /// Drawn in place of [icon], 16 dp wide (the timer ring).
  final Widget? leading;
  final Color? background;
  final Color? foreground;
  final bool outlined;
  final bool mono;

  factory Pill.royal(BuildContext context, String label, {IconData? icon}) =>
      Pill(
        label: label,
        icon: icon,
        background: context.brand.royalTint,
        foreground: context.brand.onRoyalTint,
      );

  factory Pill.amber(
    BuildContext context,
    String label, {
    IconData? icon,
    bool mono = false,
  }) => Pill(
    label: label,
    icon: icon,
    background: context.brand.amberTint,
    foreground: context.brand.amber,
    mono: mono,
  );

  factory Pill.success(BuildContext context, String label, {IconData? icon}) =>
      Pill(
        label: label,
        icon: icon,
        background: context.brand.successTint,
        foreground: context.brand.success,
      );

  @override
  Widget build(BuildContext context) {
    final fg = foreground ?? context.colors.onSurface;
    final style = mono
        ? monoStyle(context, color: fg)
        : context.text.labelSmall?.copyWith(color: fg);
    // Colours change smoothly (the timer turning red in the last minute).
    return AnimatedContainer(
      duration: Motion.of(context, Motion.surfaceEnter),
      curve: Motion.enterCurve,
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.xs,
      ),
      decoration: BoxDecoration(
        color: background ?? context.colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(999),
        border: outlined || background == null
            ? Border.all(color: context.colors.outlineVariant)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: Space.xs),
          ] else if (icon != null) ...[
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: Space.xs),
          ],
          Flexible(
            child: Text(label, style: style, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(text, style: context.text.titleLarge),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// "4.5 / 6.0" in the display style. The score counts up from 1.0 when it
/// first shows, and from the previous score when it changes.
class BandFigure extends StatelessWidget {
  const BandFigure({super.key, required this.band, this.large = true});
  final double band;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${bandText(context, band)} ${context.l10n.bandScale}',
      child: ExcludeSemantics(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: band),
          duration: Motion.of(context, Motion.gauge),
          curve: Motion.gaugeCurve,
          builder: (context, shown, _) => _figure(context, shown),
        ),
      ),
    );
  }

  Widget _figure(BuildContext context, double shown) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          bandText(context, shown),
          style:
              (large ? context.text.displayMedium : context.text.headlineLarge)
                  ?.copyWith(
                    color: context.brand.royal,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
        ),
        const SizedBox(width: Space.xs),
        Text(
          context.l10n.bandScale,
          style: context.text.headlineSmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Circular percentage ring for the skill breakdown.
class RingProgress extends StatelessWidget {
  const RingProgress({
    super.key,
    required this.value,
    required this.center,
    this.size = 56,
    this.color,
  });

  final double value;
  final Widget center;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1)),
        duration: Motion.of(context, Motion.gauge),
        curve: Motion.gaugeCurve,
        builder: (context, shown, child) => CustomPaint(
          painter: _RingPainter(
            value: shown,
            color: color ?? context.brand.royal,
            track: context.colors.surfaceContainer,
          ),
          child: child,
        ),
        child: Center(child: center),
      ),
    );
  }
}

/// The time left on a [Countdown], shrinking continuously rather than
/// second by second: a ring, or with [pie] a disc that empties like a
/// kitchen timer (legible at icon size).
class CountdownRing extends StatelessWidget {
  const CountdownRing({
    super.key,
    required this.countdown,
    required this.color,
    this.size = 16,
    this.stroke = 2.5,
    this.pie = false,
  });

  final Countdown countdown;
  final Color color;
  final double size;
  final double stroke;
  final bool pie;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: countdown,
      builder: (context, _) => TweenAnimationBuilder<double>(
        tween: Tween(end: countdown.fraction),
        duration: Motion.of(context, Motion.tick),
        builder: (context, shown, _) => SizedBox.square(
          dimension: size,
          child: CustomPaint(
            painter: pie
                ? _PiePainter(value: shown, color: color)
                : _RingPainter(
                    value: shown,
                    color: color,
                    track: color.withValues(alpha: 0.25),
                    stroke: stroke,
                  ),
          ),
        ),
      ),
    );
  }
}

/// A thin outline and, inside it, the share of time left as a sector
/// starting at 12 o'clock.
class _PiePainter extends CustomPainter {
  _PiePainter({required this.value, required this.color});
  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const outline = 1.5;
    final rect = (Offset.zero & size).deflate(outline / 2);
    canvas.drawOval(
      rect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = outline,
    );
    if (value > 0) {
      canvas.drawArc(
        rect.deflate(outline + 1),
        -math.pi / 2,
        math.pi * 2 * value,
        true,
        Paint()..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_PiePainter old) =>
      old.value != value || old.color != color;
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.value,
    required this.color,
    required this.track,
    this.stroke = 6,
  });
  final double value;
  final Color color;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final base = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawArc(rect, 0, math.pi * 2, false, base);
    if (value > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        math.pi * 2 * value,
        false,
        base
          ..color = color
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value ||
      old.color != color ||
      old.track != track ||
      old.stroke != stroke;
}

class ThinProgress extends StatelessWidget {
  const ThinProgress({
    super.key,
    required this.value,
    this.color,
    this.semanticsLabel,
  });
  final double value;
  final Color? color;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    // Fills up from empty when it first shows, then glides to each new
    // value. Screen readers get the final value straight away.
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1)),
        duration: Motion.of(context, Motion.gauge),
        curve: Motion.gaugeCurve,
        builder: (context, shown, _) => LinearProgressIndicator(
          value: shown,
          minHeight: 10,
          color: color ?? context.brand.success,
          backgroundColor: context.colors.surfaceContainer,
          semanticsLabel: semanticsLabel,
          semanticsValue: '${(value * 100).round()}%',
        ),
      ),
    );
  }
}

/// Countdown that ticks every second. Listen to it to rebuild.
class Countdown extends ChangeNotifier {
  Countdown(this.total, {this.onDone});

  final int total;
  final VoidCallback? onDone;
  late int remaining = total;
  Timer? _timer;

  bool get running => _timer != null;

  void start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      remaining--;
      notifyListeners();
      if (remaining <= 0) {
        stop();
        onDone?.call();
      }
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  int get elapsed => total - remaining;

  /// Share of the time left, from 1 (start) to 0 (time up).
  double get fraction => total <= 0 ? 0 : (remaining / total).clamp(0, 1);

  @override
  void dispose() {
    stop();
    super.dispose();
  }
}

/// Amber timer pill showing mm:ss, as in the exam bar mockup. A ring
/// empties as time runs out; the pill turns red for the last minute and
/// pulses at each of the last 10 seconds.
class TimerPill extends StatefulWidget {
  const TimerPill({super.key, required this.countdown});
  final Countdown countdown;

  @override
  State<TimerPill> createState() => _TimerPillState();
}

class _TimerPillState extends State<TimerPill>
    with SingleTickerProviderStateMixin {
  static const _finalSeconds = 10;

  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
    value: 1,
  );
  late final _scale = _pulse.drive(
    Tween<double>(begin: 1.12, end: 1).chain(CurveTween(curve: Curves.easeOut)),
  );

  @override
  void initState() {
    super.initState();
    widget.countdown.addListener(_tick);
  }

  @override
  void didUpdateWidget(TimerPill old) {
    super.didUpdateWidget(old);
    if (old.countdown != widget.countdown) {
      old.countdown.removeListener(_tick);
      widget.countdown.addListener(_tick);
    }
  }

  void _tick() {
    final left = widget.countdown.remaining;
    if (left > 0 &&
        left <= _finalSeconds &&
        !(MediaQuery.maybeDisableAnimationsOf(context) ?? false)) {
      _pulse.forward(from: 0);
    }
    setState(() {});
  }

  @override
  void dispose() {
    widget.countdown.removeListener(_tick);
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final countdown = widget.countdown;
    final low = countdown.remaining <= 60;
    final foreground = low
        ? context.colors.onErrorContainer
        : context.brand.amber;
    return Semantics(
      label: context.l10n.timeLeft,
      value: clock(countdown.remaining),
      child: ExcludeSemantics(
        child: ScaleTransition(
          scale: _scale,
          child: Pill(
            label: clock(countdown.remaining),
            leading: CountdownRing(
              countdown: countdown,
              color: foreground,
              pie: true,
            ),
            mono: true,
            background: low
                ? context.colors.errorContainer
                : context.brand.amberTint,
            foreground: foreground,
          ),
        ),
      ),
    );
  }
}

/// Round outlined icon button used in headers.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });
  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        backgroundColor: context.colors.surfaceContainerLowest,
        foregroundColor: context.colors.onSurface,
        side: BorderSide(color: context.colors.outlineVariant),
        minimumSize: const Size(40, 40),
      ),
    );
  }
}

enum OptionState { idle, selected, correct, wrong, dimmed }

/// A-D answer card from the reading mockup.
class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.letter,
    required this.text,
    required this.state,
    this.onTap,
  });

  final String letter;
  final String text;
  final OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final b = context.brand;
    final (bg, border, width, badgeBg, badgeFg) = switch (state) {
      OptionState.selected => (
        b.royalTint,
        b.royal,
        2.0,
        b.royal,
        Brand.onRoyal,
      ),
      OptionState.correct => (
        b.successTint,
        b.success,
        2.0,
        b.success,
        Colors.white,
      ),
      OptionState.wrong => (c.errorContainer, c.error, 2.0, c.error, c.onError),
      OptionState.dimmed => (
        c.surfaceContainerLowest,
        c.outlineVariant,
        1.0,
        c.surfaceContainer,
        c.onSurfaceVariant,
      ),
      OptionState.idle => (
        c.surfaceContainerLowest,
        c.outlineVariant,
        1.0,
        c.surfaceContainer,
        c.onSurfaceVariant,
      ),
    };
    return Semantics(
      button: true,
      selected: state == OptionState.selected,
      child: AnimatedContainer(
        duration: Motion.stateChange,
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(Radii.md),
          border: Border.all(color: border, width: width),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.md),
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(Space.md - (width - 1)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      letter,
                      style: context.text.labelSmall?.copyWith(color: badgeFg),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Text(
                      text,
                      style: context.text.bodyMedium?.copyWith(
                        color: state == OptionState.dimmed
                            ? c.onSurfaceVariant
                            : c.onSurface,
                      ),
                    ),
                  ),
                  if (state == OptionState.correct)
                    Icon(Icons.check_circle, size: 20, color: b.success),
                  if (state == OptionState.wrong)
                    Icon(Icons.cancel, size: 20, color: c.error),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Explanation shown after an answer, with the blocker it points to.
class ExplanationPanel extends StatelessWidget {
  const ExplanationPanel({
    super.key,
    required this.correct,
    required this.explanation,
    this.blocker,
    this.correctAnswer,
  });

  final bool correct;
  final String explanation;
  final Blocker? blocker;
  final String? correctAnswer;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final accent = correct ? context.brand.success : context.brand.amber;
    final tint = correct ? context.brand.successTint : context.brand.amberTint;
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(Space.md),
        decoration: BoxDecoration(
          color: tint,
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  correct ? Icons.check_circle : Icons.info_outline,
                  size: 18,
                  color: accent,
                ),
                const SizedBox(width: Space.sm),
                Text(
                  correct ? l.answerCorrect : l.answerIncorrect,
                  style: context.text.labelLarge?.copyWith(color: accent),
                ),
              ],
            ),
            if (correctAnswer != null && !correct) ...[
              const SizedBox(height: Space.xs),
              Text(
                '${l.correctAnswer}: $correctAnswer',
                style: context.text.labelLarge,
              ),
            ],
            const SizedBox(height: Space.xs),
            Text(explanation, style: context.text.bodyMedium),
            if (blocker != null && !correct) ...[
              const SizedBox(height: Space.sm),
              Text(
                l.blockerLabel(blocker!.label(l)),
                style: context.text.labelMedium?.copyWith(
                  color: context.brand.amber,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The hint toggle chip from the reading mockup.
class HintToggle extends StatefulWidget {
  const HintToggle({super.key, required this.hint});
  final String hint;

  @override
  State<HintToggle> createState() => _HintToggleState();
}

class _HintToggleState extends State<HintToggle> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ActionChip(
          onPressed: () => setState(() => _open = !_open),
          avatar: Icon(
            Icons.lightbulb_outline,
            size: 18,
            color: context.brand.amber,
          ),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.l10n.showHint, style: context.text.labelMedium),
              Icon(_open ? Icons.expand_less : Icons.expand_more, size: 18),
            ],
          ),
          backgroundColor: context.colors.surfaceContainerLow,
          shape: const StadiumBorder(),
        ),
        AnimatedSize(
          duration: Motion.surfaceEnter,
          curve: Motion.enterCurve,
          child: _open
              ? Padding(
                  padding: const EdgeInsets.only(top: Space.sm),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(Space.md),
                    decoration: BoxDecoration(
                      color: context.brand.amberTint,
                      borderRadius: BorderRadius.circular(Radii.md),
                    ),
                    child: Text(
                      widget.hint,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.brand.amber,
                      ),
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

/// Shows a confirmation before leaving a running exercise.
Future<bool> confirmQuit(BuildContext context) async {
  final l = context.l10n;
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(l.quitTitle),
      content: Text(l.quitBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(l.quitStay),
        ),
        TextButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(l.quitLeave),
        ),
      ],
    ),
  );
  return ok ?? false;
}

/// Bottom bar with full-width actions, above the system gesture area.
class BottomActions extends StatelessWidget {
  const BottomActions({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            Space.md,
            Space.page,
            Space.md,
          ),
          child: Row(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const SizedBox(width: Space.md),
                Expanded(child: children[i]),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// What a screen shows for the instant it takes to read from the phone, or
/// while a short step is saved: a sentence when there is something to say,
/// otherwise nothing. Never an endless spinner (real waits show a 0-100 %
/// bar, see AnalysisScreen).
class WaitingNote extends StatelessWidget {
  const WaitingNote({super.key, this.message, this.hint});
  final String? message;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    if (message == null && hint == null) return const SizedBox.expand();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Space.xl),
        child: Semantics(
          liveRegion: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (message != null)
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: context.text.titleMedium,
                ),
              if (hint != null) ...[
                const SizedBox(height: Space.xs),
                Text(
                  hint!,
                  textAlign: TextAlign.center,
                  style: context.text.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A short explanatory note: an icon and a sentence on a quiet background.
class InfoNote extends StatelessWidget {
  const InfoNote({super.key, required this.text, this.icon});
  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainer,
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Space.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon ?? Icons.info_outline,
              size: 20,
              color: context.colors.onSurfaceVariant,
            ),
            const SizedBox(width: Space.md),
            Expanded(child: Text(text, style: context.text.bodyMedium)),
          ],
        ),
      ),
    );
  }
}
