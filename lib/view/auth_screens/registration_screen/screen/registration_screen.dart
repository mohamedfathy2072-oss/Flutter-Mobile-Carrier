import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/constant/assets.dart';
import '../../../../core/constant/color.dart';
import '../../../../gen/fonts.gen.dart';
import '../../../../widgets/lorry_button.dart';
import '../../../../widgets/lorry_text.dart';
import '../controller/registration_controller.dart';
import '../../widget/auth_phone_field.dart';
import '../../widget/auth_text_field.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegistrationController());

    return Scaffold(
      backgroundColor: const Color(0xfff8f9fa),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 40.h),
              
              // Logo
              Center(
                child: Container(
                  width: 250.w,
                  height: 120.h,
                  decoration: BoxDecoration(
                    color: AppColor.btnColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.asset(
                      Assets.logo,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              
              SizedBox(height: 40.h),
              
               LorryText(
                 text: "التسجيل",
                 textAlign: TextAlign.right,
                 fontSize: 28.sp,
                 fontWeight: FontWeight.bold,
                 color: AppColor.textBlue,
              ),
              
              SizedBox(height: 8.h),
              
              const LorryText(
                text: "سيتم التحقق من الترخيص قبل إكمال التسجيل",
                textAlign: TextAlign.right,
                fontSize: 16,
                color: AppColor.textBlue,
              ),
              
              SizedBox(height: 10.h),
              
              // Company Name
              _buildLabel("اسم الشركة"),
              AuthTextField(
                controller: controller.companyNameController,
                hint: "شركة 1",
              ),
              
              SizedBox(height: 10.h),
              
              // CR Number
              _buildLabel("رقم السجل التجاري"),
              AuthTextField(
                controller: controller.crNumberController,
                hint: "619148484494949494",
                keyboardType: TextInputType.number,

              ),
              
              SizedBox(height: 10.h),
              
              // Mobile Number
              _buildLabel("رقم الموبايل"),
              AuthPhoneField(controller: controller.phoneController),
              
              SizedBox(height: 10.h),
              
              // Email
              _buildLabel("البريد الالكتروني"),
              AuthTextField(
                controller: controller.emailController,
                hint: "co@example.com",
                keyboardType: TextInputType.emailAddress,
              ),
              
              SizedBox(height: 14.h),
              
              // Terms and Conditions
              Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: 8.h,
                children: [
                   LorryText(
                    text: "أوافق على جميع ",
                    color: AppColor.textBlue,
                    fontSize: 14.sp,
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: LorryText(
                      text: "شروط الخدمة",
                      fontFamily: FontFamily.neoSansArabic,
                      color: AppColor.textBlueSec,
                      decoration: TextDecoration.underline,
                      fontSize: 14.sp,
                    ),
                  ),
                   LorryText(
                    text: " و",
                    color: AppColor.textBlue,
                     fontSize: 14.sp,
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: LorryText(
                      text: "سياسة الخصوصية",
                      fontFamily: FontFamily.neoSansArabic,
                      color: AppColor.textBlueSec,
                      decoration: TextDecoration.underline,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Obx(() => Checkbox(
                    value: controller.acceptTerms.value,
                    onChanged: controller.toggleAcceptTerms,
                    activeColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )),
                ],
              ),
              
              SizedBox(height: 2.h),
              
              // Verify Button
              LorryButton(
                onPressed: controller.verifyLicense,
                text: "التحقق من الترخيص",
                fontSize: 18.sp,
                foregroundColor: Colors.white,
              ),
              
              SizedBox(height: 24.h),
              
              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: controller.goToLogin,
                    child: LorryText(
                      text: "تسجيل الدخول",
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColor.textBlueSec,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  LorryText(
                    text: " ؟ لديك حساب",
                    fontSize: 16,
                    color: AppColor.lightGrey,
                  ),
                ],
              ),
              
              SizedBox(height: 40.h),
              

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: LorryText(
        text: label,
        textAlign: TextAlign.right,
        fontSize: 14,
        color: Colors.grey[600],
      ),
    );
  }

}
