part of 'new_pwd_screen_view.dart';

class NewPwdScreenViewController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isConfirmHidden = true.obs;
  final isLoading = false.obs;

  void togglePassword() => isPasswordHidden.toggle();
  void toggleConfirm() => isConfirmHidden.toggle();

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Please enter a new password";
    if (value.length < 8) return "At least 8 characters";
    if (!RegExp(r'\d').hasMatch(value)) return "Include at least one number";
    return null;
  }

  String? validateConfirm(String? value) {
    if (value == null || value.isEmpty) return "Please confirm your password";
    if (value != passwordController.text) return "Passwords do not match";
    return null;
  }

  Future<void> resetPassword() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      // TODO: replace with your real API call, e.g.
      // await authService.resetPassword(passwordController.text);
      await Future.delayed(const Duration(seconds: 1));

      Get.snackbar(
        "Password updated",
        "You can now log in with your new password.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: AppColors.primaryDark,
        margin: const EdgeInsets.all(16),
        borderRadius: 20,
      );
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      Get.snackbar(
        "Reset failed",
        "Something went wrong. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.accent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 20,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
