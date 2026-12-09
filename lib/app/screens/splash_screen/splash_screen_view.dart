import 'package:cloe_planner_project/app/routes/app_routes.dart';
import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/fade_slide_in.dart';
import 'package:cloe_planner_project/widgets/floating.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'splash_screen_binding.dart';
part 'splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenViewController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.lightMode,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/bg_screen/bg_screen.png",
            fit: BoxFit.cover,
          ),

          // Floating decorations (data comes from the controller)
          ...controller.decorations.map(
            (d) => Positioned(
              top: size.height * d.top,
              left: d.left == null ? null : size.width * d.left!,
              right: d.right == null ? null : size.width * d.right!,
              child: Floating(
                distance: d.distance,
                phase: d.phase,
                duration: Duration(milliseconds: d.durationMs),
                child: _decoration(d),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildContent(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        const SizedBox(height: 150),

        // 1) Logo first
        FadeSlideIn(
          delayMs: controller.logoDelay,
          durationMs: controller.logoDuration,
          offsetY: 40,
          child: Floating(
            distance: 12,
            duration: const Duration(milliseconds: 3000),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: width * 0.7,
                  height: width * 0.7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.55),
                        blurRadius: 70,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  "assets/images/logo/cloud.png",
                  width: width * 0.80,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 25),

        // 2) Text after the logo
        FadeSlideIn(
          delayMs: controller.titleDelay,
          child: Text(
            controller.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.fredoka(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
              height: 1.1,
            ),
          ),
        ),
        const SizedBox(height: 5),
        FadeSlideIn(
          delayMs: controller.highlightDelay,
          child: Text(
            controller.highlight,
            textAlign: TextAlign.center,
            style: GoogleFonts.fredoka(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: AppColors.accent,
              height: 1.1,
              shadows: [
                Shadow(
                  color: AppColors.accent.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 40),

        FadeSlideIn(
          delayMs: controller.subtitleDelay,
          child: Text(
            controller.subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),

        const SizedBox(height: 80),

        // 3) Button last
        FadeSlideIn(
          delayMs: controller.buttonDelay,
          offsetY: 50,
          child: CustomBtn(
            label: controller.buttonLabel,
            onPressed: controller.onGetStarted,
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  // Soft glowing pill or dot, depending on the data
  Widget _decoration(SplashDecoration d) {
    final isDot = d.shape == DecorShape.dot;

    return Container(
      width: d.width,
      height: d.height,
      decoration: BoxDecoration(
        color: d.color,
        shape: isDot ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isDot ? null : BorderRadius.circular(d.height),
        boxShadow: [
          BoxShadow(
            color: d.color.withValues(alpha: 0.6),
            blurRadius: isDot ? 18 : 16,
            spreadRadius: isDot ? 1 : 0,
            offset: isDot ? Offset.zero : const Offset(0, 4),
          ),
        ],
      ),
    );
  }
}
