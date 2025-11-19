import 'package:blinkit_clone/app/constants/app_color.dart';
import 'package:blinkit_clone/app/constants/app_fonts.dart';
import 'package:blinkit_clone/app/constants/app_strings.dart';
import 'package:blinkit_clone/app/constants/custom_textformfield.dart' show CustomTextFormField;
import 'package:blinkit_clone/app/modules/auth/curver_painter_class.dart';
import 'package:blinkit_clone/app/modules/auth/signup_screen/signup_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  final SignUpScreenController controller = Get.put(SignUpScreenController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
       resizeToAvoidBottomInset: false,
      body: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: size.height * 0.3,
              child: CustomPaint(
                painter: CurvePainter(color: Colors.orange.shade400, isTop: true),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: size.height * 0.3,
              child: CustomPaint(
                painter: CurvePainter(color: Colors.blue.shade400, isTop: false),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.1,
                vertical: size.height * 0.12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.register,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppFonts.fontFamily,
                    ),
                  ),
                  SizedBox(height: 50),
                  CustomTextFormField(
                    hintText: AppStrings.name,
                    controller: controller.userNameController,
                    prefixIcon: Icons.person,
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: AppStrings.email,
                    controller: controller.emailController,
                    prefixIcon: Icons.email,
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: AppStrings.password,
                    controller: controller.passwordController,
                    prefixIcon: Icons.lock,
                  ), SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: AppStrings.address,
                    controller: controller.addressController,
                    prefixIcon: Icons.location_on,
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: controller.goToLogin,
                        child: Text(
                          AppStrings.login,
                          style: TextStyle(color: Colors.orange,fontFamily: AppFonts.fontFamily,fontSize: 16),
                        ),
                      ),
                      FloatingActionButton(
                        backgroundColor: AppColors.primaryColor,
                        onPressed: controller.register,
                        child: Icon(Icons.check, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey.shade200,
    );
  }
}
