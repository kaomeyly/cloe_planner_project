part of 'resigter_screen_view.dart';

class ResigterScreenViewController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isConfirmHidden = true.obs;
  final isLoading = false.obs;

  void togglePassword() => isPasswordHidden.toggle();
  void toggleConfirm() => isConfirmHidden.toggle();

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return "Please enter your name";
    if (value.trim().length < 2) return "Name is too short";
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return "Please enter your email";
    if (!GetUtils.isEmail(value.trim())) return "Enter a valid email";
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Please enter a password";
    if (value.length < 6) return "At least 6 characters";
    return null;
  }

  String? validateConfirm(String? value) {
    if (value == null || value.isEmpty) return "Please confirm your password";
    if (value != passwordController.text) return "Passwords do not match";
    return null;
  }

  Future<void> register() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));

      Get.snackbar(
        "Account created",
        "Welcome to Cloe! Please log in.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: AppColors.primaryDark,
        margin: const EdgeInsets.all(16),
        borderRadius: 20,
      );
      Get.back(); // return to login
    } catch (e) {
      Get.snackbar(
        "Sign up failed",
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

  void goToLogin() => Get.back();

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
