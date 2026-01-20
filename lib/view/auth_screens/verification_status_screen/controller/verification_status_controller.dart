import 'package:get/get.dart';
import '../../../../core/constant/app_routes.dart';
import '../widget/success_verification_dialog.dart';

class VerificationStatusController extends GetxController {
  
  void onContinue() {
    Get.dialog(
      SuccessVerificationDialog(
        onContinue: () {
          Get.offAllNamed(AppRoutes.homeScreen);
        },
      ),
      barrierDismissible: false,
    );
  }

  void onContactSupport() {
    // Implement contact support logic
    print("Contact Support Clicked");
  }

  void onBack() {
    Get.back();
  }
}
