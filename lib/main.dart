import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'app/constants/app_color.dart';
import 'app/modules/splash_screen/splash_screen.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // // Initialize local storage
  // await AppLocalStorage.init();
  // await AppConstants.loadUserDetails();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Home Cleaning User App',
      debugShowCheckedModeBanner: false,
      // initialBinding: InitialBinding(),
      home: SplashScreen(), // ✅ start with splash
      getPages: AppPages.routes,
      theme: ThemeData(primaryColor: AppColors.appColor),
    );
  }
}
