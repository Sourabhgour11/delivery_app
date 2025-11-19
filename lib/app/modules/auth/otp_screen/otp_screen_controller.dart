import 'package:get/get.dart';

class OTPScreenController extends GetxController {
  // MUST BE RxList<String> — NOT RxString
  RxList<String> otp = List<String>.filled(6, "").obs;

  void setDigit(int index, String value) {
    otp[index] = value;
  }

  String get otpCode => otp.join();
}
