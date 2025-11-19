import 'package:blinkit_clone/app/modules/bottom_nav_screen/bottom_nav_screen_controller.dart';
import 'package:get/get.dart';

class BottomNavScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavController>(() => BottomNavController());
  }
}
