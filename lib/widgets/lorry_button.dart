import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/constant/color.dart';
import 'lorry_text.dart';

class LorryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Gradient? gradient;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;
  final Widget? child;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final BoxBorder? border;
  final double? fontSize;

  const LorryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height,
    this.width,
    this.gradient,
    this.borderRadius = 10,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    this.textStyle,
    this.child,
    this.backgroundColor,
    this.foregroundColor,
    this.border,
    this.fontSize
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width ?? double.infinity,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: backgroundColor ?? AppColor.btnColor,
          border: border,
        ),
        child: Center(
          child:
              child ??
              LorryText(
                text: text,
                color: foregroundColor ?? AppColor.white,
                fontSize:fontSize ?? 15.sp,
                fontWeight: FontWeight.w500,
              ),
        ),
      ),
    );
  }
}
