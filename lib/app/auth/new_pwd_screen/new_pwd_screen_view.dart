import 'package:cloe_planner_project/app/routes/app_routes.dart';
import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/custom_text_field.dart';
import 'package:cloe_planner_project/widgets/fade_slide_in.dart';
import 'package:cloe_planner_project/widgets/keyboard_dismiss.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'new_pwd_screen_binding.dart';
part 'new_pwd_screen_controller.dart';

class NewPwdScreenView extends GetView<NewPwdScreenViewController> {
  const NewPwdScreenView({super.key});

  // Small, spaced, uppercase label like the design
  TextStyle get _labelStyle => GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
    color: Colors.grey,
  );

  @override
  Widget build(BuildContext context) {
    return KeyboardDismiss(
      child: Scaffold(
        backgroundColor: AppColors.lightMode,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: AppColors.lightMode,
          elevation: 0,
          leadingWidth: 40,
          leading: IconButton(
            padding: EdgeInsets.zero,
            onPressed: Get.back,
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
              size: 25,
            ),
          ),
        ),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                _buildHeader(),
                SizedBox(height: 36),
                _buildFields(),
                SizedBox(height: 36),
                FadeSlideIn(
                  delayMs: 450,
                  child: Obx(
                    () => CustomBtn(
                      label: controller.isLoading.value
                          ? "Please wait..."
                          : "Reset Password",
                      onPressed: controller.isLoading.value
                          ? null
                          : controller.resetPassword,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeSlideIn(
      child: Column(
        children: [
          Text(
            "New Password",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              height: 1,
            ),
          ),
          SizedBox(height: 40),
          Image.asset(
            "assets/images/auth_image/lock.png",
            width: 60,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 15),
          Text(
            "Create new password",
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 3),
          Text(
            "Must be at least 8 characters with a number",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFields() {
    return Column(
      children: [
        FadeSlideIn(
          delayMs: 250,
          child: Obx(
            () => CustomTextField(
              controller: controller.passwordController,
              label: "NEW PASSWORD",
              labelStyle: _labelStyle,
              hint: "New password",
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
        SizedBox(height: 22),
        FadeSlideIn(
          delayMs: 350,
          child: Obx(
            () => CustomTextField(
              controller: controller.confirmController,
              label: "CONFIRM PASSWORD",
              labelStyle: _labelStyle,
              hint: "Confirm new password",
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
      ],
    );
  }
}
