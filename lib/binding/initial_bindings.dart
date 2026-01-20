import 'package:get/get.dart';
import '../view/auth_screens/splash_screen/controller/splash_controller.dart';
class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}
