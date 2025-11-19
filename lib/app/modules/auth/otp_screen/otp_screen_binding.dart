import 'package:blinkit_clone/app/modules/auth/otp_screen/otp_screen_controller.dart';
import 'package:get/get.dart';

class OtpScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OTPScreenController>(() => OTPScreenController());
  }
}
