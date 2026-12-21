import 'package:cloe_planner_project/app/routes/app_routes.dart';
import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/custom_text_field.dart';
import 'package:cloe_planner_project/widgets/fade_slide_in.dart';
import 'package:cloe_planner_project/widgets/keyboard_dismiss.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'login_screen_binding.dart';
part 'login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenViewController> {
  const LoginScreenView({super.key});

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
        SizedBox(height: 60),
        FadeSlideIn(
          child: Image.asset(
            "assets/images/logo/cloud.png",
            width: width * 0.45,
          ),
        ),
        SizedBox(height: 16),
        FadeSlideIn(
          delayMs: 150,
          child: Column(
            children: [
              Text(
                "Welcome back,",
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  height: 1.1,
                ),
              ),
              Text(
                "Softly.",
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accent,
                  height: 1.1,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Log in to continue planning your day.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 32),
        FadeSlideIn(
          delayMs: 300,
          child: CustomTextField(
            controller: controller.emailController,
            label: "Email Adress",
            hint: "Email",
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: controller.validateEmail,
          ),
        ),
        SizedBox(height: 20),
        FadeSlideIn(
          delayMs: 400,
          child: Obx(
            () => CustomTextField(
              controller: controller.passwordController,
              label: "Password",
              hint: "Password",
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: controller.isPasswordHidden.value,
              textInputAction: TextInputAction.done,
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
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Get.toNamed(AppRoutes.forgetPassword);
            },
            child: Text(
              "Forgot password?",
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
          ),
        ),

        SizedBox(height: 25),

        FadeSlideIn(
          delayMs: 500,
          child: Obx(
            () => CustomBtn(
              label: controller.isLoading.value ? "Please wait..." : "Log In",
              onPressed: controller.isLoading.value ? null : controller.login,
            ),
          ),
        ),
        SizedBox(height: 24),
        FadeSlideIn(
          delayMs: 600,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account? ",
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textlight,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.register);
                },
                child: Text(
                  "Create account",
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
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
