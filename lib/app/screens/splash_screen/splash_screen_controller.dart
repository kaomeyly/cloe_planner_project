part of 'splash_screen_view.dart';

enum DecorShape { pill, dot }

// Data for one floating shape. top/left/right are fractions of the screen size.
class SplashDecoration {
  const SplashDecoration({
    required this.shape,
    required this.color,
    required this.width,
    required this.height,
    required this.top,
    this.left,
    this.right,
    required this.distance,
    required this.durationMs,
    this.phase = 0,
  });

  final DecorShape shape;
  final Color color;
  final double width;
  final double height;
  final double top;
  final double? left;
  final double? right;
  final double distance;
  final int durationMs;
  final double phase;
}

class SplashScreenViewController extends GetxController {
  // Text
  final title = "Plan your day,";
  final highlight = "Softly.";
  final subtitle =
      "Cloe keeps your tasks, calendar and little wins in one place.";
  final buttonLabel = "Get Started";

  // Animation timings (ms)
  final logoDelay = 0;
  final logoDuration = 1000;
  final titleDelay = 1100;
  final highlightDelay = 1300;
  final subtitleDelay = 1500;
  final buttonDelay = 1800;

  // Floating shapes
  final decorations = const <SplashDecoration>[
    SplashDecoration(
      shape: DecorShape.pill,
      color: AppColors.accent,
      width: 44,
      height: 26,
      top: 0.15,
      left: 0.12,
      distance: 8,
      durationMs: 2600,
    ),
    SplashDecoration(
      shape: DecorShape.dot,
      color: Color(0xFFFFD25E),
      width: 48,
      height: 48,
      top: 0.20,
      right: 0.18,
      distance: 12,
      durationMs: 3200,
      phase: 0.5,
    ),
    SplashDecoration(
      shape: DecorShape.pill,
      color: Color(0xFFA8DDBE),
      width: 70,
      height: 30,
      top: 0.46,
      left: 0.06,
      distance: 10,
      durationMs: 3800,
      phase: 0.3,
    ),
    SplashDecoration(
      shape: DecorShape.dot,
      color: AppColors.primary,
      width: 18,
      height: 18,
      top: 0.40,
      right: 0.05,
      distance: 7,
      durationMs: 2900,
      phase: 0.8,
    ),
  ];

  // Navigation
  void onGetStarted() {
    Get.toNamed(AppRoutes.login);
  }
}
