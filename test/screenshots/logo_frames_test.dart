/// Renders frames of the splash animation to build/screenshots/logo/, to
/// check the reveal by eye:
///
///     SCREENSHOTS=1 flutter test test/screenshots/logo_frames_test.dart
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toefl_master/ui/brand.dart';

final _enabled = Platform.environment['SCREENSHOTS'] == '1';

void main() {
  testWidgets('splash animation frames', (tester) async {
    tester.view.physicalSize = const Size(1600, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const times = [0.12, 0.3, 0.45, 0.53, 0.56, 0.62, 0.75, 1.0];
    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: ColoredBox(
          color: LogoGeometry.indigo,
          child: Row(
            textDirection: TextDirection.ltr,
            children: [
              for (final t in times)
                Expanded(
                  child: Center(
                    child: CustomPaint(
                      size: const Size.square(120),
                      painter: LogoRevealPainter(t),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    final render =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await render.toImage();
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('build/screenshots/logo/frames.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(data!.buffer.asUint8List());
    });
  }, skip: !_enabled);
}
