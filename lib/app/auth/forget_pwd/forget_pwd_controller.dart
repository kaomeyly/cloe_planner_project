part of 'forget_pwd_view.dart';

class ForgetPwdViewController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return "Please enter your email";
    if (!GetUtils.isEmail(value.trim())) return "Enter a valid email";
    return null;
  }

  void sendResetCode() {
    if (!formKey.currentState!.validate()) return;
    Get.snackbar(
      "Reset Code Sent",
      "Please check your email for the reset code.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primary,
      colorText: AppColors.primaryDark,
      margin: const EdgeInsets.all(16),
      borderRadius: 20,
    );
  }
}
