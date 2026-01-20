import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constant/app_routes.dart';

class RegistrationController extends GetxController {
  final companyNameController = TextEditingController();
  final crNumberController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  
  final acceptTerms = false.obs;
  
  void toggleAcceptTerms(bool? value) {
    acceptTerms.value = value ?? false;
  }
  
  void verifyLicense() {
    // Logic for verifying license
    print("Verifying license for ${companyNameController.text}");
    Get.toNamed(AppRoutes.verificationStatusScreen);
  }
  
  void goToLogin() {
    // Navigate to login
    Get.back();
  }

  @override
  void onClose() {
    companyNameController.dispose();
    crNumberController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
