import 'package:blinkit_clone/app/modules/auth/forgot_otp_screen/forgot_otp_screen.dart';
import 'package:blinkit_clone/app/modules/auth/forgot_otp_screen/forgot_otp_screen_binding.dart';
import 'package:blinkit_clone/app/modules/auth/forgot_password_screen/forgot_password_screen.dart';
import 'package:blinkit_clone/app/modules/auth/forgot_password_screen/forgot_password_screen_binding.dart';
import 'package:blinkit_clone/app/modules/auth/login_screen/login_screen.dart';
import 'package:blinkit_clone/app/modules/auth/login_screen/login_screen_binding.dart';
import 'package:blinkit_clone/app/modules/auth/otp_screen/otp_screen.dart';
import 'package:blinkit_clone/app/modules/auth/otp_screen/otp_screen_binding.dart';
import 'package:blinkit_clone/app/modules/auth/signup_screen/signup_screen.dart';
import 'package:blinkit_clone/app/modules/auth/signup_screen/signup_screen_binding.dart';
import 'package:blinkit_clone/app/modules/bottom_nav_screen/bottom_nav_screen.dart';
import 'package:blinkit_clone/app/modules/bottom_nav_screen/bottom_nav_screen_binding.dart';
import 'package:blinkit_clone/app/modules/splash_screen/splash_screen.dart';
import 'package:blinkit_clone/app/modules/splash_screen/splash_screen_binding.dart';
import 'package:get/get.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: SplashScreenBinding(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.signUp,
      page: () => SignupScreen(),
      binding: SignUpScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => OtpScreen(),
      binding: OtpScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => ForgotPasswordScreen(),
      binding: ForgotPasswordScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotOtp,
      page: () => ForgotOtpScreen(),
      binding: ForgotOtpScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.bottomNavScreen,
      page: () => StylishBottomNavBar(),
      binding: BottomNavScreenBinding(),
    ),
    //
    // GetPage(
    //   name: AppRoutes.userBookingScreen,
    //   page: () => UserBookingScreen(),
    //   binding: UserBookingScreenBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.getContent,
    //   page: () => GetContentScreen(),
    //   binding: GetContentBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.deleteAccount,
    //   page: () => DeleteScreen(),
    //   binding: DeleteScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.signUp,
    //   page: () => SignUpScreen(),
    //   binding: SignUpScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.otp,
    //   page: () => OtpScreenScreen(),
    //   binding: OtpScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.forgotPassword,
    //   page: () => ForgotPasswordScreen(),
    //   binding: ForgotPasswordScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.forgotOtp,
    //   page: () => ForgotOtpScreen(),
    //   binding: ForgotOtpScreenBinding(),
    // ),
    //
    //
    // GetPage(
    //   name: AppRoutes.subCategory,
    //   page: () => SubCategoriesScreen(),
    //   binding: SubCategoriesScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.bookServiceStep1,
    //   page: () => BookServiceStep1Screen(),
    //   binding: BookServiceStep1ScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.bookServiceStep2,
    //   page: () => BookServiceStep2Screen(),
    //   binding: BookServiceStep2ScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.bookServiceStep3,
    //   page: () => BookServiceStep3Screen(),
    //   binding: BookServiceStep3ScreenBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.userBottomNav,
    //   page: () => UserBottomNavScreen(),
    //   binding: UserBottomNavBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.favourite,
    //   page: () => FavouritesScreen(),
    //   binding: FavouritesScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.deleteAccount,
    //   page: () => DeleteScreen(),
    //   binding: DeleteScreenBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.bookingDetails,
    //   page: () => BookingDetailsScreen(),
    //   binding: BookingDetailsScreenBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.editProfile,
    //   page: () => EditProfileScreen(),
    //   binding: EditProfileScreenBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.changePassword,
    //   page: () => ChangePasswordScreen(),
    //   binding: ChangePasswordScreenBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.contactUs,
    //   page: () => ContactUsScreen(),
    //   binding: ContactUsBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.transactionsHistoryScreen,
    //   page: () => TransactionHistoryScreen(),
    //   binding: TransactionHistoryScreenBinding(),
    // ),
    //
    // GetPage(
    //   name: AppRoutes.subSubCategoryScreen,
    //   page: () => SubSubCategoryScreen(),
    //   binding: SubSubCategoryBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.serviceDetailsScreen,
    //   page: () => ServiceDetailsScreen(),
    //   binding: ServiceDetailsScreenBinding(),
    // ),
  ];
}
