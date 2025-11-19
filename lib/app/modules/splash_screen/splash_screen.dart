import 'package:blinkit_clone/app/constants/app_images.dart';
import 'package:blinkit_clone/app/constants/app_style.dart';
import 'package:blinkit_clone/app/modules/splash_screen/splash_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  final SplashScreenController controller = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blueAccent,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // FlutterLogo(size: 100),
            Image.asset(AppImageAssets.splashBgImage,height: AppStyle.screenHeight(context),fit: BoxFit.cover,),
          ],
        ),
      ),
    );
  }
}
