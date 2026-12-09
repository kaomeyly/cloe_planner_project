part of 'resigter_screen_view.dart';

class ResigterScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => ResigterScreenViewController());
   }
}