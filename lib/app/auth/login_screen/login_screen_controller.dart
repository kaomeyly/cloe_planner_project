part of 'login_screen_view.dart';

class LoginScreenViewController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isLoading = false.obs;

  void togglePassword() => isPasswordHidden.toggle();

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return "Please enter your email";
    if (!GetUtils.isEmail(value.trim())) return "Enter a valid email";
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Please enter your password";
    if (value.length < 6) return "At least 6 characters";
    return null;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    await Future.delayed(
      const Duration(seconds: 1),
    ); // replace with your API call
    isLoading.value = false;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
