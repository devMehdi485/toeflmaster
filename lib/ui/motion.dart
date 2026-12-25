import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// Small, purposeful motion shared by every screen. Each widget here shows
/// its end state at once when the phone asks for reduced motion.

/// Fades and slides [child] in when it first appears. Give items of a list
/// increasing [index] values so they arrive one after another.
///
/// The delay is part of the animation (no timer), so tests can settle.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.index = 0,
    this.offset = 16,
  });

  final Widget child;

  /// Position in a staggered group: each step waits 55 ms more.
  final int index;

  /// How far below its place the child starts, in logical pixels.
  final double offset;

  static const step = Duration(milliseconds: 55);
  static const duration = Duration(milliseconds: 420);

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _shown;

  @override
  void initState() {
    super.initState();
    final delay = Reveal.step * widget.index.clamp(0, 12);
    final total = delay + Reveal.duration;
    _controller = AnimationController(vsync: this, duration: total);
    _shown = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        delay.inMicroseconds / total.inMicroseconds,
        1,
        curve: Motion.enterCurve,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    if (Motion.of(context, Reveal.duration) == Duration.zero) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _shown,
    builder: (context, child) => Opacity(
      opacity: _shown.value,
      child: Transform.translate(
        offset: Offset(0, widget.offset * (1 - _shown.value)),
        child: child,
      ),
    ),
    child: widget.child,
  );
}

/// Sinks [child] slightly while a finger is on it, like a physical key.
/// It only listens: taps still reach the button or card inside.
class Pressable extends StatefulWidget {
  const Pressable({super.key, required this.child, this.scale = 0.97});

  final Widget child;
  final double scale;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool down) {
    if (_down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) => _set(true),
    onPointerUp: (_) => _set(false),
    onPointerCancel: (_) => _set(false),
    child: AnimatedScale(
      scale: _down ? widget.scale : 1,
      duration: Motion.of(context, Motion.stateChange),
      curve: Curves.easeOut,
      child: widget.child,
    ),
  );
}

/// A number that counts up to [value] when it appears or changes.
class CountUp extends StatelessWidget {
  const CountUp({
    super.key,
    required this.value,
    required this.format,
    this.style,
    this.duration = Motion.gauge,
  });

  final double value;
  final String Function(double shown) format;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: value),
    duration: Motion.of(context, duration),
    curve: Motion.gaugeCurve,
    builder: (context, shown, _) => Text(format(shown), style: style),
  );
}

/// Light vibrations at the moments that matter: never on every tap.
abstract final class Haptics {
  /// A choice changes (a slider step, a chip).
  static Future<void> select() => HapticFeedback.selectionClick();

  /// Something is confirmed or created.
  static Future<void> confirm() => HapticFeedback.mediumImpact();
}
