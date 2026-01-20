import 'package:get/get.dart';
import 'package:lorry_carrier/view/auth_screens/splash_screen/controller/splash_controller.dart';
import 'package:lorry_carrier/view/auth_screens/splash_screen/screen/splash_screen.dart';
import 'package:lorry_carrier/view/home_screen/controller/home_controller.dart';
import 'package:lorry_carrier/view/home_screen/screen/home_screen.dart';
import 'view/auth_screens/registration_screen/controller/registration_controller.dart';
import 'view/auth_screens/registration_screen/screen/registration_screen.dart';
import 'view/auth_screens/verification_status_screen/controller/verification_status_controller.dart';
import 'view/auth_screens/verification_status_screen/screen/verification_status_screen.dart';

import 'core/constant/app_routes.dart';

List<GetPage<dynamic>>? routes = [
  ///Auth Screens
  GetPage(
    name: AppRoutes.splashScreen,
    page: () => SplashScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut(() => SplashController());
    }),
  ),

  GetPage(
    name: AppRoutes.registrationScreen,
    page: () => const RegistrationScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut(() => RegistrationController());
    }),
    transition: Transition.fadeIn,
    transitionDuration: const Duration(milliseconds: 800),
  ),

  GetPage(
    name: AppRoutes.verificationStatusScreen,
    page: () => const VerificationStatusScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut(() => VerificationStatusController());
    }),
  ),

  ///Home Screens
  GetPage(
    name: AppRoutes.homeScreen,
    page: () => const HomeScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut(() => HomeController());
    }),
  ),
];
