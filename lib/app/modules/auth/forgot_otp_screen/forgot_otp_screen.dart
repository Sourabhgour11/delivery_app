import 'package:blinkit_clone/app/constants/app_color.dart' show AppColors;
import 'package:blinkit_clone/app/constants/app_strings.dart';
import 'package:blinkit_clone/app/constants/app_style.dart';
import 'package:blinkit_clone/app/constants/common_snackbar.dart';
import 'package:blinkit_clone/app/modules/auth/forgot_otp_screen/forgot_otp_screen_controller.dart';
import 'package:blinkit_clone/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotOtpScreen extends StatelessWidget {
  final ForgotOtpScreenController controller = Get.put(ForgotOtpScreenController());

  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  @override
  Widget build(BuildContext context) {
    return Scaffold(resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Stack(
          children: [
            // ---------------- TOP WAVE ----------------
            Positioned(
              top: -80,
              left: -80,
              child: Container(
                height: AppStyle.heightPercent(context, 35),
                width: AppStyle.widthPercent(context, 75),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF9800), Color(0xFFFFB74D)],
                  ),
                  borderRadius: BorderRadius.circular(200),
                ),
              ),
            ),

            // ---------------- BOTTOM WAVE ----------------
            Positioned(
              bottom: -100,
              right: -60,
              child: Container(
                height: AppStyle.heightPercent(context, 35),
                width: AppStyle.widthPercent(context, 75),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0093FF), Color(0xFF2BB5FF)],
                  ),
                  borderRadius: BorderRadius.circular(250),
                ),
              ),
            ),

            // ---------------- MAIN CONTENT ----------------
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 140),

                    Text(
                      AppStrings.forgotOtp,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: AppStyle.heightPercent(context, 5)),

                    Text(
                      AppStrings.enterTheSixDigitCodeSentToYourMobile,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontFamily: AppFonts.fontFamily,
                      ),
                    ),

                    SizedBox(height: AppStyle.heightPercent(context, 4)),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(6, (index) => _otpBox(index)),
                      ),
                    ),

                    Align(
                      alignment: AlignmentGeometry.topRight,
                      child: TextButton(
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.login);
                        },
                        style: ButtonStyle(
                          textStyle: MaterialStateProperty.all(
                            TextStyle(
                              fontSize: 14,
                              fontFamily: AppFonts.fontFamily,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ), // <-- increase text size here
                          ),
                        ),
                        child: Text(AppStrings.backToLogin),
                      ),
                    ),

                    // Spacer(),

                    Center(
                      child: FloatingActionButton(
                        // backgroundColor: Color(0xFF00C27A),
                        backgroundColor: AppColors.primaryColor,
                        onPressed: () {
                          String code = controller.otpCode;
                          if (code.length != 6) {
                            CommonSnackBar.show(message: AppStrings.enterValidSixDigitOtp,title: AppStrings.error,type: SnackType.error);
                            return;
                          }
                          CommonSnackBar.show(message: "Entered: $code",title: "OTP",type: SnackType.success);
                        },
                        child: Icon(Icons.arrow_forward, color: Colors.white),
                      ),
                    ),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= OTP TEXT FIELD BOX =================
  Widget _otpBox(int index) {
    return Container(
      height: 55,
      width: 45,
      child: TextField(
        focusNode: focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),

        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),

        // ------------ On Number Input ------------
        onChanged: (value) {
          if (value.isNotEmpty) {
            controller.setDigit(index, value);

            // Move to next field automatically
            if (index < 5) {
              FocusScope.of(Get.context!).requestFocus(focusNodes[index + 1]);
            }
          } else {
            // Backspace moves to previous field
            if (index > 0) {
              FocusScope.of(Get.context!).requestFocus(focusNodes[index - 1]);
            }
          }
        },
      ),
    );
  }
}
