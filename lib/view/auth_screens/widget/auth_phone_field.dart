import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constant/color.dart';
import '../../../widgets/lorry_text.dart';

class AuthPhoneField extends StatelessWidget {
  final TextEditingController controller;

  const AuthPhoneField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.left,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "5151648",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              ),
            ),
          ),
          Container(
            height: 30.h,
            width: 1,
            color: Colors.grey[200],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                const LorryText(
                  text: "+966",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColor.textBlue,
                ),
                SizedBox(width: 8.w),
                // Saudi Flag Placeholder
                Container(
                  width: 24.w,
                  height: 16.h,
                  color: Colors.green,
                  child: Image.asset("assets/images/saudi_flag.png")
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
