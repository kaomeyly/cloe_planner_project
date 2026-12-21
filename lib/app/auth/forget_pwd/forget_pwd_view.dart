import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/custom_text_field.dart';
import 'package:cloe_planner_project/widgets/fade_slide_in.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'forget_pwd_binding.dart';
part 'forget_pwd_controller.dart';

class ForgetPwdView extends GetView<ForgetPwdViewController> {
  const ForgetPwdView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMode,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: Get.back,
          child: Icon(Icons.arrow_back_ios_rounded, color: Colors.black),
        ),
        backgroundColor: AppColors.lightMode,
        elevation: 0,
        titleSpacing: 0,
        toolbarHeight: 60,
        title: Text(
          "Forget Password",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(children: [SizedBox(height: 75), _buildHeader()]),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Center(
          child: Image.asset(
            "assets/images/auth_image/key_image.png",
            width: 60,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Reset your password",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 5),
        Text(
          "Enter your email and we’ll send you a reset code.",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 42),
        FadeSlideIn(
          delayMs: 300,
          child: CustomTextField(
            controller: controller.emailController,
            label: "Email Address",
            hint: "Email",
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: controller.validateEmail,
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Text(
            "Make sure this is the email you used to register your Cloe account.",
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
        SizedBox(height: 42),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: CustomBtn(
            label: 'Send Reset Code',
            onPressed: controller.sendResetCode,
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Remember your password?",
              style: GoogleFonts.poppins(
                color: AppColors.textlight,
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(width: 5),
            GestureDetector(
              onTap: () => Get.back(),
              child: Text(
                "Login",
                style: GoogleFonts.poppins(
                  color: AppColors.primaryDark,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
