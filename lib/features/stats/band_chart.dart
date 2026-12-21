import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../ui/labels.dart';
import '../../ui/theme.dart';

/// Overall band per day on a fixed 1–6 scale, with a dashed target line.
/// Touch or drag shows a crosshair and the value for the nearest day.
class BandChart extends StatefulWidget {
  const BandChart({
    super.key,
    required this.points,
    required this.from,
    required this.to,
    required this.target,
  });

  final List<({DateTime day, double band})> points;
  final DateTime from;
  final DateTime to;
  final double target;

  @override
  State<BandChart> createState() => _BandChartState();
}

class _BandChartState extends State<BandChart> {
  int? _selected;

  static const _left = 28.0;
  static const _right = 36.0;
  static const _top = 12.0;
  static const _bottom = 24.0;

  double _x(DateTime d, double width) {
    final span = widget.to.difference(widget.from).inHours.clamp(1, 1 << 30);
    final t = d.difference(widget.from).inHours / span;
    return _left + t * (width - _left - _right);
  }

  void _pick(Offset pos, double width) {
    if (widget.points.isEmpty) return;
    var best = 0;
    var dist = double.infinity;
    for (var i = 0; i < widget.points.length; i++) {
      final d = (_x(widget.points[i].day, width) - pos.dx).abs();
      if (d < dist) {
        dist = d;
        best = i;
      }
    }
    setState(() => _selected = best);
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFmt = DateFormat.MMMd(locale);
    final l = context.l10n;
    return LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth;
        return GestureDetector(
          onTapDown: (d) => _pick(d.localPosition, width),
          onHorizontalDragStart: (d) => _pick(d.localPosition, width),
          onHorizontalDragUpdate: (d) => _pick(d.localPosition, width),
          onHorizontalDragEnd: (_) => setState(() => _selected = null),
          child: SizedBox(
            height: 200,
            width: width,
            child: CustomPaint(
              painter: _ChartPainter(
                points: widget.points,
                target: widget.target,
                selected: _selected,
                x: (d) => _x(d, width),
                line: context.brand.chartLine,
                surface: context.colors.surfaceContainerLowest,
                grid: context.colors.surfaceContainerHigh,
                text: context.colors.onSurface,
                textMuted: context.colors.onSurfaceVariant,
                tooltipBg: context.colors.inverseSurface,
                tooltipFg: context.colors.onInverseSurface,
                labelStyle: monoStyle(
                  context,
                  size: 11,
                  color: context.colors.onSurfaceVariant,
                ),
                fromLabel: dateFmt.format(widget.from),
                toLabel: dateFmt.format(widget.to),
                targetLabel: l.targetBand(bandText(context, widget.target)),
                bandLabel: (b) => bandText(context, b),
                dateLabel: dateFmt.format,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter({
    required this.points,
    required this.target,
    required this.selected,
    required this.x,
    required this.line,
    required this.surface,
    required this.grid,
    required this.text,
    required this.textMuted,
    required this.tooltipBg,
    required this.tooltipFg,
    required this.labelStyle,
    required this.fromLabel,
    required this.toLabel,
    required this.targetLabel,
    required this.bandLabel,
    required this.dateLabel,
  });

  final List<({DateTime day, double band})> points;
  final double target;
  final int? selected;
  final double Function(DateTime) x;
  final Color line, surface, grid, text, textMuted, tooltipBg, tooltipFg;
  final TextStyle labelStyle;
  final String fromLabel, toLabel, targetLabel;
  final String Function(double) bandLabel;
  final String Function(DateTime) dateLabel;

  static const _top = _BandChartState._top;
  static const _bottom = _BandChartState._bottom;
  static const _left = _BandChartState._left;
  static const _right = _BandChartState._right;

  double _y(double band, Size size) {
    final h = size.height - _top - _bottom;
    return _top + (1 - (band - 1) / 5) * h;
  }

  TextPainter _tp(String s, TextStyle style) => TextPainter(
    text: TextSpan(text: s, style: style),
    textDirection: TextDirection.ltr,
  )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    final right = size.width - _right;
    // Gridlines and y labels: hairline, solid, recessive.
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (var b = 1; b <= 6; b++) {
      final y = _y(b.toDouble(), size);
      canvas.drawLine(Offset(_left, y), Offset(right, y), gridPaint);
      final tp = _tp('$b', labelStyle);
      tp.paint(canvas, Offset(_left - tp.width - 8, y - tp.height / 2));
    }
    // X labels at both ends.
    final from = _tp(fromLabel, labelStyle);
    from.paint(canvas, Offset(_left, size.height - from.height));
    final to = _tp(toLabel, labelStyle);
    to.paint(canvas, Offset(right - to.width, size.height - to.height));

    // Target: 1.5 px dashed, secondary text colour, named at its end.
    final ty = _y(target, size);
    final dash = Paint()
      ..color = textMuted
      ..strokeWidth = 1.5;
    for (var sx = _left; sx < right; sx += 10) {
      canvas.drawLine(
        Offset(sx, ty),
        Offset((sx + 6).clamp(_left, right), ty),
        dash,
      );
    }
    final tl = _tp(targetLabel, labelStyle);
    tl.paint(canvas, Offset(_left + 4, ty - tl.height - 2));

    if (points.isEmpty) return;
    final offsets = [
      for (final p in points) Offset(x(p.day), _y(p.band, size)),
    ];

    // Area wash at 10 %.
    if (offsets.length > 1) {
      final area = Path()..moveTo(offsets.first.dx, _y(1, size));
      for (final o in offsets) {
        area.lineTo(o.dx, o.dy);
      }
      area
        ..lineTo(offsets.last.dx, _y(1, size))
        ..close();
      canvas.drawPath(area, Paint()..color = line.withValues(alpha: 0.10));
      final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
      for (final o in offsets.skip(1)) {
        path.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = line
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round,
      );
    }

    // Markers with a 2 px surface ring.
    for (final o in offsets) {
      canvas.drawCircle(o, 6, Paint()..color = surface);
      canvas.drawCircle(o, 4, Paint()..color = line);
    }

    // Value at the end of the line, in text colour.
    final lastLabel = _tp(
      bandLabel(points.last.band),
      labelStyle.copyWith(color: text),
    );
    final last = offsets.last;
    final lx = (last.dx + 8).clamp(0.0, size.width - lastLabel.width);
    lastLabel.paint(canvas, Offset(lx, last.dy - lastLabel.height / 2));

    // Crosshair and tooltip.
    final s = selected;
    if (s != null && s < offsets.length) {
      final o = offsets[s];
      canvas.drawLine(
        Offset(o.dx, _top),
        Offset(o.dx, size.height - _bottom),
        Paint()
          ..color = textMuted
          ..strokeWidth = 1,
      );
      canvas.drawCircle(o, 7, Paint()..color = surface);
      canvas.drawCircle(o, 5, Paint()..color = line);
      final tip = _tp(
        '${dateLabel(points[s].day)}  ${bandLabel(points[s].band)}',
        labelStyle.copyWith(color: tooltipFg, fontSize: 12),
      );
      const pad = 6.0;
      final w = tip.width + pad * 2;
      final h = tip.height + pad * 2;
      final tx = (o.dx - w / 2).clamp(0.0, size.width - w);
      final tyTip = (o.dy - h - 12).clamp(0.0, size.height - h);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(tx, tyTip, w, h),
          const Radius.circular(6),
        ),
        Paint()..color = tooltipBg,
      );
      tip.paint(canvas, Offset(tx + pad, tyTip + pad));
    }
  }

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.points != points ||
      old.selected != selected ||
      old.target != target ||
      old.line != line;
}
