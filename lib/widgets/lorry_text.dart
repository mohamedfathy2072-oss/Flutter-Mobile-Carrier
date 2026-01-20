import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../gen/fonts.gen.dart';

class LorryText extends StatelessWidget {
  final String text;

  final double fontSize;
  final int? maxLines;
  final FontWeight fontWeight;
  final Color? color;
  final TextDecoration? decoration;
  final TextAlign? textAlign;
  final String fontFamily;
  final Alignment? alignment;
  final TextOverflow? textOverflow;
  final bool? softWrap;
  final FontStyle? fontStyle;
  const LorryText({
    super.key,
    this.text = '',
    this.fontSize = 18,
    this.color,
    this.fontWeight = FontWeight.w500,
    this.decoration,
    this.textAlign,
    this.fontFamily = FontFamily.neoSansArabic,
    this.alignment,
    this.textOverflow,
    this.maxLines = 1,
    this.softWrap,
    this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Text(
        text,
        textAlign: textAlign,
        overflow: textOverflow,
        maxLines: maxLines,
        style: TextStyle(
            decoration: decoration,
            height: 1.3,
            fontSize: fontSize,
            fontWeight: fontWeight,
            fontFamily: fontFamily,
            color: color,
            fontStyle: fontStyle),
        softWrap: softWrap,
      ),
    );
  }
}
