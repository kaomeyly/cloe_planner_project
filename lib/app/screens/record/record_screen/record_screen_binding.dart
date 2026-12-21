part of 'record_screen_view.dart';

class RecordScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => RecordScreenViewController());
   }
}