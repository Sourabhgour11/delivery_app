import 'package:blinkit_clone/app/modules/auth/forgot_password_screen/forgot_password_screen_controller.dart';
import 'package:get/get.dart';

class ForgotPasswordScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
  }
}
