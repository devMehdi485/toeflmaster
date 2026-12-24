import 'package:material_ui/material_ui.dart';

/// The four-colour Google "G" for the sign-in button, drawn from the path
/// data of Google's sign-in branding assets (18 × 18 grid).
class GoogleLogo extends StatelessWidget {
  const GoogleLogo({super.key, this.size = 20});
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: const _GooglePainter());
}

class _GooglePainter extends CustomPainter {
  const _GooglePainter();

  static const _parts = [
    (
      Color(0xFFEA4335),
      'M9 3.48c1.69 0 2.83.73 3.48 1.34l2.54-2.48C13.46.89 11.43 0 9 0 '
          '5.48 0 2.44 2.02.96 4.96l2.91 2.26C4.6 5.05 6.62 3.48 9 3.48z',
    ),
    (
      Color(0xFF4285F4),
      'M17.64 9.2c0-.74-.06-1.28-.19-1.84H9v3.34h4.96c-.1.83-.64 2.08-1.84 '
          '2.92l2.84 2.2c1.7-1.57 2.68-3.88 2.68-6.62z',
    ),
    (
      Color(0xFFFBBC05),
      'M3.88 10.78A5.54 5.54 0 0 1 3.58 9c0-.62.11-1.22.29-1.78L.96 '
          '4.96A9.008 9.008 0 0 0 0 9c0 1.45.35 2.82.96 4.04l2.92-2.26z',
    ),
    (
      Color(0xFF34A853),
      'M9 18c2.43 0 4.47-.8 5.96-2.18l-2.84-2.2c-.76.53-1.78.9-3.12.9-2.38 '
          '0-4.4-1.57-5.12-3.74L.97 13.04C2.45 15.98 5.48 18 9 18z',
    ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 18, size.height / 18);
    for (final (color, data) in _parts) {
      canvas.drawPath(parseSvgPath(data), Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_GooglePainter oldDelegate) => false;
}

/// Minimal SVG path parser: M L H V C A Z, absolute and relative, with
/// implicit repeats. Enough for the logo above.
Path parseSvgPath(String data) {
  final tokens = RegExp(
    r'[MmLlHhVvCcAaZz]|-?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?',
  ).allMatches(data).map((m) => m[0]!).toList();
  final path = Path();
  var i = 0;
  var cmd = 'M';
  var cur = Offset.zero;
  var start = Offset.zero;
  double next() => double.parse(tokens[i++]);
  bool isCommand(String t) => RegExp(r'^[A-Za-z]$').hasMatch(t);

  while (i < tokens.length) {
    if (isCommand(tokens[i])) cmd = tokens[i++];
    final rel = cmd == cmd.toLowerCase();
    Offset pt(double x, double y) => rel ? cur + Offset(x, y) : Offset(x, y);
    switch (cmd.toUpperCase()) {
      case 'M':
        cur = pt(next(), next());
        start = cur;
        path.moveTo(cur.dx, cur.dy);
        cmd = rel ? 'l' : 'L'; // following pairs are line-tos
      case 'L':
        cur = pt(next(), next());
        path.lineTo(cur.dx, cur.dy);
      case 'H':
        final x = next();
        cur = Offset(rel ? cur.dx + x : x, cur.dy);
        path.lineTo(cur.dx, cur.dy);
      case 'V':
        final y = next();
        cur = Offset(cur.dx, rel ? cur.dy + y : y);
        path.lineTo(cur.dx, cur.dy);
      case 'C':
        final c1 = pt(next(), next());
        final c2 = pt(next(), next());
        final end = pt(next(), next());
        path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy);
        cur = end;
      case 'A':
        final rx = next();
        final ry = next();
        final rotation = next();
        final largeArc = next() != 0;
        final sweep = next() != 0;
        final end = pt(next(), next());
        path.arcToPoint(
          end,
          radius: Radius.elliptical(rx, ry),
          rotation: rotation,
          largeArc: largeArc,
          clockwise: sweep,
        );
        cur = end;
      case 'Z':
        path.close();
        cur = start;
        cmd = ''; // numbers after Z without a command are skipped
      default:
        i++; // unknown token: skip
    }
  }
  return path;
}
