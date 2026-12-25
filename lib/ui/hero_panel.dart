import 'package:material_ui/material_ui.dart';

import 'brand.dart';
import 'theme.dart';

/// The one place on a screen that draws the eye: an indigo-to-royal panel
/// with the logo's ascending path faintly drawn behind its content. Text
/// and icons inside are white; use [HeroPanel.button] for its main action.
class HeroPanel extends StatelessWidget {
  const HeroPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Space.xl),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  static const _from = LogoGeometry.indigo;
  static const _to = Brand.royal;

  /// A white button that stands out on the panel.
  static ButtonStyle button(BuildContext context) => FilledButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: _from,
    minimumSize: const Size.fromHeight(52),
    textStyle: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
  );

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Radii.xl + 4);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_from, _to],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x264338CA),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: CustomPaint(
            painter: const _PathMotif(),
            child: Padding(
              padding: padding,
              child: IconTheme.merge(
                data: const IconThemeData(color: Colors.white),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.white),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A small outlined label on a [HeroPanel], such as the exam countdown.
class HeroChip extends StatelessWidget {
  const HeroChip({super.key, required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: figures(context.text.labelMedium, color: Colors.white),
          ),
        ),
      ],
    ),
  );
}

/// The logo's M, faint, rising out of the bottom-right corner. Its size
/// does not grow with the panel, so it stays in the corner.
class _PathMotif extends CustomPainter {
  const _PathMotif();

  @override
  void paint(Canvas canvas, Size size) {
    const scale = 1.6;
    final origin = Offset(size.width - 70 * scale, size.height - 52 * scale);
    final path = Path();
    for (final (i, p) in LogoGeometry.points.indexed) {
      final q = origin + p * scale;
      i == 0 ? path.moveTo(q.dx, q.dy) : path.lineTo(q.dx, q.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0x14FFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = LogoGeometry.strokeWidth * scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_PathMotif oldDelegate) => false;
}
