part of 'variety_otp_forget_pwd_view.dart';

class VarietyOtpForgetPwdViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => VarietyOtpForgetPwdViewController());
   }
}