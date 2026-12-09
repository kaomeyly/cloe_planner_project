part of 'forget_pwd_view.dart';

class ForgetPwdViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => ForgetPwdViewController());
   }
}