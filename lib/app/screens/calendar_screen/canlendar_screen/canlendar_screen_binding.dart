part of 'canlendar_screen_view.dart';

class CanlendarScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => CanlendarScreenViewController());
   }
}