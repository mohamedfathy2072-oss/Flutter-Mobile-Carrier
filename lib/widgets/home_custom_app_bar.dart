import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../core/constant/app_routes.dart';
import '../core/constant/assets.dart';
import '../core/constant/color.dart';
import 'lorry_text.dart';

class HomeCustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeCustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    bool isArabic = Get.locale?.languageCode == 'ar';
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.profileScreen),
            child: CircleAvatar(
              radius: 28.r,
              backgroundImage: const AssetImage(Assets.avatar),
            ),
          ),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: isArabic ? CrossAxisAlignment.start : CrossAxisAlignment.start,
            children: [
              LorryText(
                text: "welcome_ahmed".tr,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColor.dark,
              ),
              LorryText(
                text: "orders_after_review".tr,
                fontSize: 14.sp,
                color: AppColor.textBlueSec,
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Icon(
              Icons.notifications_none,
              color: AppColor.iconLine,
              size: 28.w,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
