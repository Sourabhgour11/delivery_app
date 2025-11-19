import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SignUpScreenController extends GetxController {

  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final addressController = TextEditingController();

  void register() {
    // Register logic here

  }

  void goToLogin() {
    Get.back(); // or Get.to(() => LoginScreen());
  }
}










