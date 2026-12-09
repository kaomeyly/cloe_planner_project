import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/custom_text_field.dart';
import 'package:cloe_planner_project/widgets/fade_slide_in.dart';
import 'package:cloe_planner_project/widgets/keyboard_dismiss.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'resigter_screen_binding.dart';
part 'resigter_screen_controller.dart';

class ResigterScreenView extends GetView<ResigterScreenViewController> {
  const ResigterScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return KeyboardDismiss(
      child: Scaffold(
        backgroundColor: AppColors.lightMode,
        resizeToAvoidBottomInset: false,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              "assets/images/bg_screen/bg_screen.png",
              fit: BoxFit.cover,
            ),
            SafeArea(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(
                  24,
                  0,
                  24,
                  MediaQuery.of(context).viewInsets.bottom + 24,
                ),
                child: Form(
                  key: controller.formKey,
                  child: _buildContent(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        const SizedBox(height: 40),

        FadeSlideIn(
          child: Image.asset(
            "assets/images/logo/cloud.png",
            width: width * 0.35,
          ),
        ),

        SizedBox(height: 12),

        FadeSlideIn(
          delayMs: 150,
          child: Column(
            children: [
              Text(
                "Create account,",
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  height: 1.1,
                ),
              ),
              Text(
                "Softly.",
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accent,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Sign up to start planning your day.",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        FadeSlideIn(
          delayMs: 250,
          child: CustomTextField(
            controller: controller.nameController,
            label: "Full name",
            hint: "Your name",
            prefixIcon: Icons.person_outline_rounded,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            validator: controller.validateName,
          ),
        ),

        const SizedBox(height: 18),

        FadeSlideIn(
          delayMs: 320,
          child: CustomTextField(
            controller: controller.emailController,
            label: "Email",
            hint: "kaomeyly@gmail.com",
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: controller.validateEmail,
          ),
        ),

        const SizedBox(height: 18),

        FadeSlideIn(
          delayMs: 390,
          child: Obx(
            () => CustomTextField(
              controller: controller.passwordController,
              label: "Password",
              hint: "••••••••",
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: controller.isPasswordHidden.value,
              textInputAction: TextInputAction.next,
              validator: controller.validatePassword,
              suffixIcon: IconButton(
                onPressed: controller.togglePassword,
                icon: Icon(
                  controller.isPasswordHidden.value
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),

        FadeSlideIn(
          delayMs: 460,
          child: Obx(
            () => CustomTextField(
              controller: controller.confirmPasswordController,
              label: "Confirm password",
              hint: "••••••••",
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: controller.isConfirmHidden.value,
              textInputAction: TextInputAction.done,
              validator: controller.validateConfirm,
              suffixIcon: IconButton(
                onPressed: controller.toggleConfirm,
                icon: Icon(
                  controller.isConfirmHidden.value
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 28),

        FadeSlideIn(
          delayMs: 530,
          child: Obx(
            () => CustomBtn(
              label: controller.isLoading.value
                  ? "Please wait..."
                  : "Create Account",
              onPressed: controller.isLoading.value
                  ? null
                  : controller.register,
            ),
          ),
        ),

        const SizedBox(height: 24),

        FadeSlideIn(
          delayMs: 600,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Already have an account? ",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              GestureDetector(
                onTap: controller.goToLogin,
                child: Text(
                  "Log in",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
