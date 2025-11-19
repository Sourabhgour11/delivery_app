import 'package:blinkit_clone/app/routes/app_routes.dart';
import 'package:get/get.dart';
import 'dart:async';

class SplashScreenController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    navigateToHome();
  }

  void navigateToHome() {
    Timer(Duration(seconds: 3), () {
      // Navigate to Home and remove splash from stack
      Get.offNamed(AppRoutes.login);
    });
  }
}
