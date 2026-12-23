import 'dart:math' as math;
import 'dart:ui' show PathMetric;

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

/// The splash animation: the M is traced along its path, then the gold dot
/// lands on the right peak. Calls [onDone] once, at the end.
class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({super.key, this.size = 120, this.onDone});
  final double size;
  final VoidCallback? onDone;

  static const duration = Duration(milliseconds: 1100);

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: AnimatedLogo.duration,
  );
  late final _stroke = CurvedAnimation(
    parent: _c,
    curve: const Interval(0, 0.7, curve: Curves.easeInOutCubic),
  );
  late final _dot = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.62, 1, curve: Curves.elasticOut),
  );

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
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => widget.onDone?.call(),
      );
    } else {
      _c.forward().whenComplete(() => widget.onDone?.call());
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (_, _) => CustomPaint(
      size: Size.square(widget.size),
      painter: LogoMarkPainter(progress: _stroke.value, dot: _dot.value),
    ),
  );
}
