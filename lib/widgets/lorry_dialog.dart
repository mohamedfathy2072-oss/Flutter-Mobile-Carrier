import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lorry_carrier/widgets/required_label.dart';
import '../../core/constant/color.dart';
import 'lorry_button.dart';
import 'lorry_text.dart';

class LorryDialog {
  static void show({
    required BuildContext context,
    required String title,
    String? description,
    Color? descriptionColor,
    String? imagePath,
    required String primaryText,
    required VoidCallback onPrimary,
    String? secondaryText,
    VoidCallback? onSecondary,

    // For dropdown (reactive)
    RxnString? dropdownValue,
    List<String>? dropdownItems,
    ValueChanged<String?>? onDropdownChanged,

    Widget? customWidget,

    // Secondary button style
    Color? secondaryBackgroundColor,
    Color? secondaryForegroundColor,
    BorderSide? secondaryBorder,
    Color? primaryBackgroundColor,
    Color? primaryForegroundColor,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (imagePath != null && imagePath.isNotEmpty) ...[
                    Image.asset(imagePath, width: 150, height: 150),
                    const SizedBox(height: 20),
                  ],

                  LorryText(
                    text: title,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                  ),
                  if (description != null) ...[
                    const SizedBox(height: 10),
                    LorryText(
                      text: description,
                      color: descriptionColor,
                      fontSize: 14,
                      textAlign: TextAlign.center,
                    ),
                  ],

                  if (customWidget != null) ...[
                    const SizedBox(height: 20),
                    customWidget,
                  ],

                  const SizedBox(height: 20),
                  if (dropdownItems != null && dropdownValue != null) ...[
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: RequiredLabel(text: "reject_reason_label".tr),
                    ),

                    const SizedBox(height: 8),

                    Obx(() {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: dropdownValue.value,
                            hint: Text("choose".tr),
                            isExpanded: true,
                            icon: const Icon(Icons.keyboard_arrow_down_rounded),
                            onChanged: onDropdownChanged,
                            items: dropdownItems.map((e) {
                              return DropdownMenuItem(
                                value: e,
                                child: Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(e),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 40),
                  ],

                  LorryButton(
                    text: primaryText,
                    onPressed: onPrimary,
                    backgroundColor:
                        primaryBackgroundColor ?? AppColor.btnColor,
                    foregroundColor: primaryForegroundColor ?? Colors.white,
                  ),

                  if (secondaryText != null) ...[
                    const SizedBox(height: 12),
                    LorryButton(
                      text: secondaryText,
                      onPressed: onSecondary,
                      backgroundColor: secondaryBackgroundColor ?? Colors.white,
                      foregroundColor: secondaryForegroundColor ?? Colors.black,
                      border: Border.all(
                        color: secondaryBorder?.color ?? Colors.black,
                        width: secondaryBorder?.width ?? 1.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
