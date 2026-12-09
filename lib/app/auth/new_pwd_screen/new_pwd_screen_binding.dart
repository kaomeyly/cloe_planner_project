part of 'new_pwd_screen_view.dart';

class NewPwdScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => NewPwdScreenViewController());
   }
}