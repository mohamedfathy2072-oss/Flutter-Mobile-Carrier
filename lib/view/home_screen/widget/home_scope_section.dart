import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constant/color.dart';
import '../../../../widgets/lorry_text.dart';

class HomeScopeSection extends StatelessWidget {
  final int number;
  final String title;
  final String subTitle;
  final String status;
  final IconData icon;
  final VoidCallback onTap;

  const HomeScopeSection({
    super.key,
    required this.number,
    required this.title,
    required this.subTitle,
    required this.status,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: const Color(0xfff5f5f5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Row(
              children: [
                Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    color: AppColor.btnColor,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Center(
                    child: LorryText(
                      text: "$number",
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: LorryText(
                    text: subTitle,
                    fontSize: 14.sp,
                    color: AppColor.dark,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12.r),
                  bottomRight: Radius.circular(12.r),
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(icon, color: AppColor.orangeColor, size: 28.w),

                  SizedBox(width: 12.w),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LorryText(
                        text: title,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textBlue,
                      ),

                      SizedBox(height: 10.h),

                      LorryText(
                        text: status,
                        fontSize: 14.sp,
                        color: AppColor.redColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
