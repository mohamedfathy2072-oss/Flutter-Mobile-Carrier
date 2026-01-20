import 'package:get/get.dart';
import '../../../../core/constant/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToNextScreen();
  }
  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 5));
    Get.offNamed(AppRoutes.registrationScreen);
  }
}
