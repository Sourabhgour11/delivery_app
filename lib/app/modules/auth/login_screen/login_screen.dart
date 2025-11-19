import 'package:blinkit_clone/app/constants/app_color.dart';
import 'package:blinkit_clone/app/constants/app_fonts.dart';
import 'package:blinkit_clone/app/constants/app_strings.dart';
import 'package:blinkit_clone/app/constants/custom_textformfield.dart';
import 'package:blinkit_clone/app/modules/auth/curver_painter_class.dart';
import 'package:blinkit_clone/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_screen_controller.dart';

class LoginScreen extends StatelessWidget {
  final LoginScreenController controller = Get.put(LoginScreenController());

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
            // Top orange curve
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: size.height * 0.3,
              child: CustomPaint(
                painter: CurvePainter(color: Colors.orange.shade400, isTop: true),
              ),
            ),
            // Bottom blue curve
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: size.height * 0.3,
              child: CustomPaint(
                painter: CurvePainter(color: Colors.blue.shade400, isTop: false),
              ),
            ),
            // Form content
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.1,
                vertical: size.height * 0.12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.login,
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,fontFamily: AppFonts.fontFamily),
                  ),
                  SizedBox(height: 50),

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
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.forgotPassword);
                      },
                      child: Text(
                        AppStrings.forgotPassword,
                        style: TextStyle(color: Colors.grey,fontFamily: AppFonts.fontFamily),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: controller.goToRegister,
                        child: Text(
                          AppStrings.register,
                          style: TextStyle(color: Colors.orange,fontFamily: AppFonts.fontFamily,fontSize: 16),
                        ),
                      ),
                      FloatingActionButton(
                        // backgroundColor: Colors.tealAccent.shade700,
                        backgroundColor: AppColors.primaryColor,
                        onPressed: controller.login,
                        child: Icon(Icons.arrow_forward, color: Colors.white),
                        mini: false,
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
