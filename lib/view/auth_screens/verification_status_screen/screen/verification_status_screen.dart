import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/constant/assets.dart';
import '../../../../core/constant/color.dart';
import '../../../../widgets/lorry_button.dart';
import '../../../../widgets/lorry_text.dart';
import '../controller/verification_status_controller.dart';

class VerificationStatusScreen extends StatelessWidget {
  const VerificationStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerificationStatusController());

    return Scaffold(
      backgroundColor: const Color(0xfff8f9fa),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 20.h),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: controller.onBack,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_back_ios_new,
                          size: 20,
                          color: AppColor.textBlue,
                        ),
                        SizedBox(width: 4.w),
                        LorryText(
                          text: "رجوع",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColor.textBlue,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.btnColor,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Image.asset(
                      Assets.logo,
                      width: 60.w,
                      height: 20.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      Assets.licenseVerification,
                      width: 280.w,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 32.h),

                    LorryText(
                      text: "جار التحقق من بيانات الترخيص",
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColor.textBlue,
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 16.h),

                    LorryText(
                      text:
                          "قد تستغرق العملية عدة دقائق حسب سرعة النظام واستجابة البيانات.",
                      fontSize: 16.sp,
                      color: AppColor.textBlue,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),

              LorryText(
                text:
                    "إذا استغرق الأمر وقتًا أطول من المعتاد، يمكنك المحاولة مرة أخرى لاحقًا أو الاتصال بالدعم.",
                fontSize: 14.sp,
                color: AppColor.textBlue,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),

              SizedBox(height: 24.h),

              // Buttons
              LorryButton(
                onPressed: controller.onContinue,
                text: "إكمال",
                fontSize: 18.sp,
                foregroundColor: Colors.white,
                backgroundColor: AppColor.btnColor,
              ),

              SizedBox(height: 16.h),

              LorryButton(
                onPressed: controller.onContactSupport,
                text: "الاتصال بالدعم",
                fontSize: 18.sp,
                foregroundColor: AppColor.btnColor,
                backgroundColor: Colors.white,
                border: Border.all(color: AppColor.btnColor),
              ),

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
