import 'package:flutter/material.dart';

class Floating extends StatefulWidget {
  const Floating({
    super.key,
    required this.child,
    this.distance = 10,
    this.duration = const Duration(seconds: 3),
    this.phase = 0,
  });

  final Widget child;
  final double distance; // how far it moves up/down
  final Duration duration;
  final double phase; // 0..1, so shapes don't all move in sync

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..value = widget.phase
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Transform.translate(
          offset: Offset(0, (t * 2 - 1) * widget.distance),
          child: child,
        );
      },
    );
  }
}
