import 'dart:math' as math;
import 'dart:ui' show PathMetric, Tangent;

import 'package:material_ui/material_ui.dart';

/// The TOEFL MASTER logo, "Ascending Path M": a white M drawn as one
/// rounded stroke whose right peak climbs higher than the left one, with a
/// gold dot on that peak (progress toward the target score).
///
/// All sizes are in a 100 × 100 box: the app icon's rounded square. The
/// Android launcher icon (res/drawable/ic_launcher_foreground.xml) and
/// docs/brand/*.svg use the same numbers; tool/brand/generate.py writes them.
abstract final class LogoGeometry {
  static const indigo = Color(0xFF4338CA);
  static const gold = Color(0xFFF5B301);

  /// The stroke, in drawing order: bottom left, left peak, valley, right
  /// peak (higher), bottom right.
  static const points = [
    Offset(31.8, 64.2),
    Offset(31.8, 42.2),
    Offset(49.4, 56.3),
    Offset(66.1, 39.2),
    Offset(66.1, 64.2),
  ];
  static const strokeWidth = 6.0;
  static const dotCenter = Offset(66.9, 35.3);
  static const dotRadius = 4.9;

  /// Corner radius of the app icon's rounded square.
  static const iconRadius = 22.0;

  static Path strokePath(double scale, [Offset origin = Offset.zero]) {
    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final p = origin + points[i] * scale;
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    return path;
  }
}

/// Paints the M and its dot in a square canvas. [progress] draws the
/// stroke from 0 to 1; [dot] scales the gold dot in (0 to 1, may overshoot).
class LogoMarkPainter extends CustomPainter {
  const LogoMarkPainter({
    this.color = Colors.white,
    this.dotColor = LogoGeometry.gold,
    this.background,
    this.progress = 1,
    this.dot = 1,
  });

  final Color color;
  final Color dotColor;

  /// Fills the rounded square behind the mark when set.
  final Color? background;
  final double progress;
  final double dot;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width, size.height) / 100;
    final origin = Offset(
      (size.width - 100 * scale) / 2,
      (size.height - 100 * scale) / 2,
    );
    if (background != null) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          origin & Size.square(100 * scale),
          Radius.circular(LogoGeometry.iconRadius * scale),
        ),
        Paint()..color = background!,
      );
    }
    if (progress > 0) {
      var path = LogoGeometry.strokePath(scale, origin);
      if (progress < 1) {
        final drawn = Path();
        final metrics = path.computeMetrics().toList();
        final total = metrics.fold<double>(
          0,
          (a, PathMetric m) => a + m.length,
        );
        var left = total * progress;
        for (final m in metrics) {
          drawn.addPath(
            m.extractPath(0, math.min(left, m.length)),
            Offset.zero,
          );
          left -= m.length;
          if (left <= 0) break;
        }
        path = drawn;
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = LogoGeometry.strokeWidth * scale
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
    if (dot > 0) {
      canvas.drawCircle(
        origin + LogoGeometry.dotCenter * scale,
        LogoGeometry.dotRadius * scale * dot,
        Paint()..color = dotColor,
      );
    }
  }

  @override
  bool shouldRepaint(LogoMarkPainter old) =>
      old.progress != progress ||
      old.dot != dot ||
      old.color != color ||
      old.dotColor != dotColor ||
      old.background != background;
}

/// The app icon: the mark on the indigo rounded square. [inverted] draws
/// an indigo mark on white, for indigo backgrounds.
class AppIcon extends StatelessWidget {
  const AppIcon({super.key, this.size = 48, this.inverted = false});
  final double size;
  final bool inverted;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'TOEFL MASTER',
    image: true,
    child: CustomPaint(
      size: Size.square(size),
      painter: inverted
          ? const LogoMarkPainter(
              background: Colors.white,
              color: LogoGeometry.indigo,
            )
          : const LogoMarkPainter(background: LogoGeometry.indigo),
    ),
  );
}

/// Icon + wordmark: small spaced "TOEFL" above a bold "MASTER". The
/// wordmark always uses Jost, whatever the interface language.
class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.height = 48, this.onDark = false});

  /// Height of the icon; the wordmark scales with it.
  final double height;

  /// White wordmark, for the indigo splash and dark bands.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final dark = onDark || Theme.of(context).brightness == Brightness.dark;
    final strong = dark ? Colors.white : const Color(0xFF0B1020);
    final soft = dark ? const Color(0xFFC7CCE0) : const Color(0xFF4B5470);
    return Semantics(
      label: 'TOEFL MASTER',
      child: ExcludeSemantics(
        child: Directionality(
          // The brand reads left to right in every language.
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(size: height, inverted: onDark),
              SizedBox(width: height * 0.28),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOEFL',
                    style: TextStyle(
                      fontFamily: 'Jost',
                      fontWeight: FontWeight.w600,
                      fontSize: height * 0.27,
                      height: 1,
                      letterSpacing: height * 0.075,
                      color: soft,
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  Text(
                    'MASTER',
                    style: TextStyle(
                      fontFamily: 'Jost',
                      fontWeight: FontWeight.w700,
                      fontSize: height * 0.52,
                      height: 1,
                      letterSpacing: height * 0.01,
                      color: strong,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The splash animation, one orchestrated moment in three beats:
///
/// 1. 0–0.80 s: a point of light traces the M; the line brightens from
///    lavender to white behind it.
/// 2. 0.85 s: the gold dot lands on the right peak with a burst of light (a
///    warm glow and two light streaks) and the logo settles from a slight
///    zoom.
/// 3. The light fades out by 1.6 s.
///
/// The animation waits for [start] (the splash uses it to load its sound),
/// then calls [onStart], [onLanded] when the dot lands, and [onDone] at the
/// end. With "remove animations" on, it shows the finished logo at once.
class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({
    super.key,
    this.size = 120,
    this.start,
    this.onStart,
    this.onLanded,
    this.onDone,
  });
  final double size;
  final Future<void>? start;
  final VoidCallback? onStart;
  final VoidCallback? onLanded;
  final VoidCallback? onDone;

  static const duration = Duration(milliseconds: 1600);

  /// When the dot lands, as a share of [duration] (0.85 s): the logo sound
  /// (assets/sounds/logo.ogg) hits its loudest point 50 ms later.
  static const landing = 0.85 / 1.6;

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: AnimatedLogo.duration,
  );
  var _landed = false;

  @override
  void initState() {
    super.initState();
    final reduceMotion = WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations;
    if (reduceMotion) {
      _c.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onLanded?.call();
        widget.onDone?.call();
      });
      return;
    }
    _c.addListener(() {
      if (!_landed && _c.value >= AnimatedLogo.landing) {
        _landed = true;
        widget.onLanded?.call();
      }
    });
    (widget.start ?? Future<void>.value()).whenComplete(() {
      if (!mounted) return;
      widget.onStart?.call();
      _c.forward().whenComplete(() {
        if (mounted) widget.onDone?.call();
      });
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: AnimatedBuilder(
      animation: _c,
      builder: (_, _) => CustomPaint(
        size: Size.square(widget.size),
        painter: LogoRevealPainter(_c.value),
      ),
    ),
  );
}

/// Paints the splash animation at time [t] (0 to 1 of
/// [AnimatedLogo.duration]). The light may spill outside the square.
class LogoRevealPainter extends CustomPainter {
  const LogoRevealPainter(this.t);
  final double t;

  static const _lavender = Color(0xFFA5B4FC);
  static const _traceEnd = 0.8 / 1.6;

  static double _seg(double t, double a, double b) =>
      ((t - a) / (b - a)).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    final trace = Curves.easeInOutCubic.transform(_seg(t, 0.03, _traceEnd));
    final dot = t < 0.48
        ? 0.0
        : Curves.elasticOut.transform(_seg(t, 0.48, 0.78));
    final burst = _seg(t, AnimatedLogo.landing, 1);
    final scale = math.min(size.width, size.height) / 100;
    final center = size.center(Offset.zero);
    final origin = center - Offset(50 * scale, 50 * scale);
    final dotCenter = origin + LogoGeometry.dotCenter * scale;

    // The burst of light behind the logo.
    if (burst > 0 && burst < 1) {
      final fade = math.pow(1 - burst, 1.4).toDouble();
      final grow = Curves.easeOutCubic.transform(burst);
      final r = size.width * (0.3 + 1.2 * grow);
      canvas.drawCircle(
        dotCenter,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              LogoGeometry.gold.withValues(alpha: 0.75 * fade),
              _lavender.withValues(alpha: 0.3 * fade),
              _lavender.withValues(alpha: 0),
            ],
            stops: const [0, 0.32, 1],
          ).createShader(Rect.fromCircle(center: dotCenter, radius: r)),
      );
      final streak = Curves.easeOutExpo.transform(burst);
      final rays = fade * fade;
      _streak(
        canvas,
        dotCenter,
        width: size.width * (0.4 + 2.6 * streak),
        height: 4 * scale,
        angle: 0,
        color: Colors.white.withValues(alpha: rays),
        blur: 1.4 * scale,
      );
      for (final angle in const [-0.55, 0.55]) {
        _streak(
          canvas,
          dotCenter,
          width: size.width * (0.25 + 1.6 * streak),
          height: 2.6 * scale,
          angle: angle,
          color: _lavender.withValues(alpha: 0.8 * rays),
          blur: 1.8 * scale,
        );
      }
      // A white flash at the impact.
      final flash = (1 - burst * 4).clamp(0.0, 1.0);
      if (flash > 0) {
        final fr = LogoGeometry.dotRadius * scale * (2 + 3 * burst * 4);
        canvas.drawCircle(
          dotCenter,
          fr,
          Paint()
            ..shader = RadialGradient(
              colors: [
                Colors.white.withValues(alpha: flash),
                Colors.white.withValues(alpha: 0),
              ],
            ).createShader(Rect.fromCircle(center: dotCenter, radius: fr)),
        );
      }
    }

    // A slight zoom when the dot lands, settling back.
    final punch = burst <= 0
        ? 0.0
        : burst < 0.08
        ? burst / 0.08
        : math.pow(1 - (burst - 0.08) / 0.92, 3).toDouble();
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(1 + 0.06 * punch);
    canvas.translate(-center.dx, -center.dy);

    if (trace > 0) {
      final full = LogoGeometry.strokePath(scale, origin);
      final metrics = full.computeMetrics().toList();
      final total = metrics.fold<double>(0, (a, PathMetric m) => a + m.length);
      final drawn = Path();
      var left = total * trace;
      Tangent? head;
      for (final m in metrics) {
        final take = math.min(left, m.length);
        drawn.addPath(m.extractPath(0, take), Offset.zero);
        head = m.getTangentForOffset(take);
        left -= take;
        if (left <= 0) break;
      }
      final width = LogoGeometry.strokeWidth * scale;
      final color = Color.lerp(_lavender, Colors.white, trace)!;
      // A soft glow under the line while it is being drawn.
      final glow = (1 - burst) * 0.35;
      if (glow > 0) {
        canvas.drawPath(
          drawn,
          Paint()
            ..color = color.withValues(alpha: glow)
            ..style = PaintingStyle.stroke
            ..strokeWidth = width * 1.8
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 3 * scale),
        );
      }
      canvas.drawPath(
        drawn,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      // The point of light leading the line.
      if (trace < 1 && head != null) {
        final r = width * 1.9;
        canvas.drawCircle(
          head.position,
          r,
          Paint()
            ..shader = RadialGradient(
              colors: [
                Colors.white.withValues(alpha: 0.95),
                Colors.white.withValues(alpha: 0),
              ],
            ).createShader(Rect.fromCircle(center: head.position, radius: r)),
        );
      }
    }
    if (dot > 0) {
      canvas.drawCircle(
        dotCenter,
        LogoGeometry.dotRadius * scale * dot,
        Paint()..color = LogoGeometry.gold,
      );
    }
    canvas.restore();
  }

  void _streak(
    Canvas canvas,
    Offset at, {
    required double width,
    required double height,
    required double angle,
    required Color color,
    required double blur,
  }) {
    final rect = Rect.fromCenter(
      center: Offset.zero,
      width: width,
      height: height,
    );
    canvas.save();
    canvas.translate(at.dx, at.dy);
    canvas.rotate(angle);
    canvas.drawOval(
      rect,
      Paint()
        ..shader = LinearGradient(
          colors: [
            color.withValues(alpha: 0),
            color,
            color.withValues(alpha: 0),
          ],
        ).createShader(rect)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(LogoRevealPainter old) => old.t != t;
}
