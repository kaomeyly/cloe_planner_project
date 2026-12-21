import 'package:cloe_planner_project/app/routes/app_routes.dart';
import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/success_check.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'success_screen_binding.dart';
part 'success_screen_controller.dart';

class SuccessScreenView extends GetView<SuccessScreenViewController> {
  const SuccessScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMode,
      body: Column(children: [SizedBox(height: 150), _buildHeader()]),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: SuccessCheck(
            size: 100,
            colors: [AppColors.primary, Color(0xFF9B87E8)], // lavender to pink
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Password Reset!",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 3),
        Column(
          children: [
            Text(
              "Your Password has been reset successfully. You can now",
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
            Text(
              "login with your new password.",
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        SizedBox(height: 60),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: CustomBtn(
            label: "Back to Login",
            onPressed: () {
              Get.offAllNamed(AppRoutes.login);
            },
            colors: [AppColors.primary, Color(0xFF9B87E8)],
          ),
        ),
      ],
    );
  }
}
