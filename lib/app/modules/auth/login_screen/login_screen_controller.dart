import 'package:blinkit_clone/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class LoginScreenController extends GetxController {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    // Login logic here
    Get.toNamed(AppRoutes.otp);
  }

  void goToRegister() {
   Get.toNamed(AppRoutes.signUp);
  }
}
