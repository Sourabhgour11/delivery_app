import 'package:blinkit_clone/app/constants/app_color.dart';
import 'package:blinkit_clone/app/constants/app_strings.dart';
import 'package:blinkit_clone/app/constants/app_style.dart';
import 'package:blinkit_clone/app/constants/custom_button.dart';
import 'package:blinkit_clone/app/constants/custom_textformfield.dart';
import 'package:blinkit_clone/app/modules/auth/curver_painter_class.dart';
import 'package:blinkit_clone/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'forgot_password_screen_controller.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final ForgotPasswordController controller = Get.put(
    ForgotPasswordController(),
  );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SizedBox(
            height: AppStyle.screenHeight(context),
            width: AppStyle.screenWidth(context),
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomPaint(
                      size: Size(double.infinity, 200), // width x height
                      painter: CurvePainter(
                        color: Colors.orange.shade400,
                        isTop: true,
                      ),
                    ),
                    CustomPaint(
                      size: Size(double.infinity, 200), // width x height
                      painter: CurvePainter(
                        color: Colors.blue.shade400,
                        isTop: false,
                      ),
                    ),
                  ],
                ),
                Center(
                  child: Container(
                    width: AppStyle.widthPercent(context, 90),
                    child: Column(
                      children: [
                        SizedBox(height: AppStyle.heightPercent(context, 20)),

                        Text(
                          AppStrings.forgotPassword,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        SizedBox(height: AppStyle.heightPercent(context, 2)),

                        Text(
                          AppStrings.enterYourEmailOrNumberToReceiveTheOtp,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 15,
                          ),
                        ),

                        SizedBox(height: AppStyle.heightPercent(context, 2)),

                        Obx(
                          () => Container(
                            width: 220,
                            height: 50,
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Stack(
                              children: [
                                // Sliding background
                                AnimatedAlign(
                                  duration: Duration(milliseconds: 250),
                                  curve: Curves.easeInOut,
                                  alignment: controller.isEmail.value
                                      ? Alignment.centerLeft
                                      : Alignment.centerRight,
                                  child: Container(
                                    width: 100,
                                    height: 42,
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade400,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                ),
                                // Text buttons
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () =>
                                          controller.isEmail.value = true,
                                      child: Container(
                                        width: 100,
                                        alignment: Alignment.center,
                                        child: Text(
                                          AppStrings.email,
                                          style: TextStyle(
                                            color: controller.isEmail.value
                                                ? Colors.white
                                                : Colors.blue.shade400,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () =>
                                          controller.isEmail.value = false,
                                      child: Container(
                                        width: 100,
                                        alignment: Alignment.center,
                                        child: Text(
                                          AppStrings.phone,
                                          style: TextStyle(
                                            color: !controller.isEmail.value
                                                ? Colors.white
                                                : Colors.blue.shade400,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: AppStyle.heightPercent(context, 2)),
                        Obx(
                          () => CustomTextFormField(
                            hintText: controller.hintText,
                            controller: controller.isEmail.value
                                ? controller.emailController
                                : controller.phoneController,
                            prefixIcon: controller.prefixIcon,
                            keyboardType: controller.keyboardType,
                          ),
                        ),
                        const SizedBox(height: 40),

                        Align(
                          alignment: AlignmentGeometry.center,
                          child: CustomElevatedButton(onPressed: (){
                            Get.toNamed(AppRoutes.forgotOtp);
                          },
                            text: AppStrings.sendOtp,
                            isEnabled: true,
                          ),
                        ),

                        SizedBox(height: AppStyle.heightPercent(context, 1)),

                        Align(
                          alignment: AlignmentGeometry.topRight,
                          child: TextButton(
                            onPressed: () {
                              Get.back();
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      // body: GestureDetector(
      //   onTap: (){
      //     FocusScope.of(context).unfocus();
      //   },
      //   child: Stack(
      //     children: [
      //       // ---------------- TOP ORANGE WAVE ----------------
      //       Positioned(
      //         top: 0,
      //         left: 0,
      //         right: 0,
      //         height: size.height * 0.3,
      //         child: CustomPaint(
      //           painter: CurvePainter(color: Colors.orange.shade400, isTop: true),
      //         ),
      //       ),
      //
      //       // ---------------- BOTTOM BLUE WAVE ----------------
      //       Positioned(
      //         bottom: 0,
      //         left: 0,
      //         right: 0,
      //         height: size.height * 0.3,
      //         child: CustomPaint(
      //           painter: CurvePainter(color: Colors.blue.shade400, isTop: false),
      //         ),
      //       ),
      //
      //       // ---------------- MAIN CONTENT ----------------
      //       SafeArea(
      //         child: Padding(
      //           padding: const EdgeInsets.symmetric(horizontal: 30),
      //           child: Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               const SizedBox(height: 140),
      //
      //               Text(
      //                 "Forgot Password",
      //                 style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
      //               ),
      //
      //               const SizedBox(height: 10),
      //
      //               Text(
      //                 "Enter your email or phone number to receive\nthe OTP.",
      //                 style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
      //               ),
      //
      //               SizedBox(height: AppStyle.heightPercent(context, 3)),
      //
      //               // ================= EMAIL / PHONE TEXTFIELD =================
      //               // _inputField(),
      //             Obx(() => Container(
      //               width: 220,
      //               height: 50,
      //               padding: EdgeInsets.all(4),
      //               decoration: BoxDecoration(
      //                 color: Colors.blue.shade50,
      //                 borderRadius: BorderRadius.circular(30),
      //               ),
      //               child: Stack(
      //                 children: [
      //                   // Sliding background
      //                   AnimatedAlign(
      //                     duration: Duration(milliseconds: 250),
      //                     curve: Curves.easeInOut,
      //                     alignment: controller.isEmail.value
      //                         ? Alignment.centerLeft
      //                         : Alignment.centerRight,
      //                     child: Container(
      //                       width: 100,
      //                       height: 42,
      //                       decoration: BoxDecoration(
      //                         color: Colors.blue.shade400,
      //                         borderRadius: BorderRadius.circular(30),
      //                       ),
      //                     ),
      //                   ),
      //                   // Text buttons
      //                   Row(
      //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                     children: [
      //                       GestureDetector(
      //                         onTap: () => controller.isEmail.value = true,
      //                         child: Container(
      //                           width: 100,
      //                           alignment: Alignment.center,
      //                           child: Text(
      //                             "Email",
      //                             style: TextStyle(
      //                               color: controller.isEmail.value
      //                                   ? Colors.white
      //                                   : Colors.blue.shade400,
      //                               fontWeight: FontWeight.bold,
      //                             ),
      //                           ),
      //                         ),
      //                       ),
      //                       GestureDetector(
      //                         onTap: () => controller.isEmail.value = false,
      //                         child: Container(
      //                           width: 100,
      //                           alignment: Alignment.center,
      //                           child: Text(
      //                             "Phone",
      //                             style: TextStyle(
      //                               color: !controller.isEmail.value
      //                                   ? Colors.white
      //                                   : Colors.blue.shade400,
      //                               fontWeight: FontWeight.bold,
      //                             ),
      //                           ),
      //                         ),
      //                       ),
      //                     ],
      //                   ),
      //                 ],
      //               ),
      //             )),
      //
      //
      //             SizedBox(height: AppStyle.heightPercent(context, 2)),
      //               Obx(() =>
      //                  CustomTextFormField(
      //                   hintText: controller.hintText,
      //                   controller: controller.isEmail.value
      //                       ? controller.emailController
      //                       : controller.phoneController,
      //                   prefixIcon: controller.prefixIcon,
      //                   keyboardType: controller.keyboardType,
      //                 ),
      //               ),
      //               const SizedBox(height: 40),
      //
      //               Align(
      //                 alignment: AlignmentGeometry.center,
      //                 child: CustomElevatedButton(
      //                   text: "Send OTP",
      //                   isEnabled: false,
      //                 ),
      //               ),
      //
      //               SizedBox(height: AppStyle.heightPercent(context, 1)),
      //
      //               Align(
      //                 alignment: AlignmentGeometry.topRight,
      //                 child: TextButton(
      //                   onPressed: () {
      //                     Get.back();
      //                   },
      //                   style: ButtonStyle(
      //                     textStyle: MaterialStateProperty.all(
      //                       TextStyle(
      //                         fontSize: 14,
      //                         fontFamily: AppFonts.fontFamily,
      //                         fontWeight: FontWeight.bold,
      //                         color: AppColors.primaryColor,
      //                       ), // <-- increase text size here
      //                     ),
      //                   ),
      //                   child: Text("Back to login"),
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      //
    );
  }

  // ================= INPUT FIELD WIDGET =================
  Widget _inputField() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        // onChanged: controller.setEmail,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
          hintText: "Enter email or phone",
          hintStyle: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }
}
