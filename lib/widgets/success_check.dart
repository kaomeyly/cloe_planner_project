import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:flutter/material.dart';

class SuccessCheck extends StatefulWidget {
  const SuccessCheck({
    super.key,
    this.size = 120,
    this.colors = const [AppColors.primary, Color(0xFF9B87E8)],
    this.iconColor = Colors.white,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
  });

  final double size;
  final List<Color> colors; // the colors that get mixed
  final Color iconColor;
  final Alignment begin;
  final Alignment end;

  @override
  State<SuccessCheck> createState() => _SuccessCheckState();
}

class _SuccessCheckState extends State<SuccessCheck>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _circleScale;
  late final Animation<double> _circleFade;
  late final Animation<double> _checkScale;
  late final Animation<double> _checkFade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _circleScale = Tween<double>(begin: 0.6, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutCubic),
      ),
    );
    _circleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _checkScale = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _checkFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 0.85, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;

    return FadeTransition(
      opacity: _circleFade,
      child: ScaleTransition(
        scale: _circleScale,
        child: Container(
          width: s,
          height: s,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: widget.colors,
              begin: widget.begin,
              end: widget.end,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.colors.first.withValues(alpha: 0.6),
                blurRadius: 30,
                spreadRadius: 4,
              ),
            ],
          ),
          child: FadeTransition(
            opacity: _checkFade,
            child: ScaleTransition(
              scale: _checkScale,
              child: Icon(
                Icons.check_rounded,
                color: widget.iconColor,
                size: s * 0.58,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
