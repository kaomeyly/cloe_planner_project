part of 'success_screen_view.dart';

class SuccessScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => SuccessScreenViewController());
   }
}