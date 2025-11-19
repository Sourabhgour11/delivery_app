import 'package:blinkit_clone/app/modules/auth/otp_screen/otp_screen_controller.dart';
import 'package:get/get.dart';

import 'forgot_otp_screen_controller.dart';

class ForgotOtpScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotOtpScreenController>(() => ForgotOtpScreenController());
  }
}
