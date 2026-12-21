part of 'variety_otp_email_view.dart';

class VarietyOtpEmailViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VarietyOtpEmailViewController());
  }
}
