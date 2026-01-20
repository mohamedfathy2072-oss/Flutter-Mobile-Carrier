import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/constant/color.dart';
import '../../../../widgets/lorry_button.dart';
import '../../../../widgets/lorry_text.dart';

class SuccessVerificationDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const SuccessVerificationDialog({
    super.key,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80.w,
              height: 80.w,
              decoration: const BoxDecoration(
                color: Color(0xff00d254),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check,
                color: Colors.white,
                size: 50.w,
              ),
            ),
            SizedBox(height: 24.h),
            LorryText(
              text: "تم التحقق من الترخيص بنجاح.",
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColor.textBlue,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
            SizedBox(height: 32.h),
            LorryButton(
              onPressed: onContinue,
              text: "متابعة",
              fontSize: 18.sp,
              foregroundColor: Colors.white,
              backgroundColor: AppColor.btnColor,
            ),
          ],
        ),
      ),
    );
  }
}
