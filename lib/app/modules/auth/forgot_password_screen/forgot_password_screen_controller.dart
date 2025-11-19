import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {

  RxBool isEmail = true.obs; // toggle state
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  String get hintText => isEmail.value ? "Enter Email" : "Enter Phone Number";

  TextInputType get keyboardType =>
      isEmail.value ? TextInputType.emailAddress : TextInputType.phone;

  IconData get prefixIcon => isEmail.value ? Icons.mail : Icons.phone;

}
