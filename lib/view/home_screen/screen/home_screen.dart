import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/constant/color.dart';
import '../../../widgets/home_custom_app_bar.dart';
import '../../../widgets/lorry_button.dart';
import '../../../widgets/lorry_text.dart';
import '../controller/home_controller.dart';
import '../widget/home_scope_section.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const HomeCustomAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.h),
                    LorryText(
                      text: "fleet_scope".tr,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColor.textBlue,
                    ),
                    SizedBox(height: 8.h),
                    LorryText(
                      text: "fleet_scope_desc".tr,
                      fontSize: 12.sp,
                      color: AppColor.textBlue,
                      maxLines: 2,
                    ),
                    const Divider(height: 40),
                    Center(
                      child: LorryText(
                        text: "at_least_one_item".tr,
                        fontSize: 16.sp,
                        color: AppColor.redColor,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    HomeScopeSection(
                      number: 1,
                      subTitle: "add_regions".tr,
                      title: "define_regions".tr,
                      status: "no_regions_defined".tr,
                      icon: Icons.map_outlined,
                      onTap: () {},
                    ),
                    HomeScopeSection(
                      number: 2,
                      subTitle: "add_vehicles".tr,
                      title: "define_vehicles".tr,
                      status: "no_vehicles_defined".tr,
                      icon: Icons.local_shipping_outlined,
                      onTap: () {},
                    ),
                    HomeScopeSection(
                      number: 3,
                      subTitle: "define_goods_type".tr,
                      title: "define_goods".tr,
                      status: "no_goods_defined".tr,
                      icon: Icons.inventory_2_outlined,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.w),
              child: LorryButton(
                onPressed: () {},
                text: "define_scope_now".tr,
                fontSize: 18.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
