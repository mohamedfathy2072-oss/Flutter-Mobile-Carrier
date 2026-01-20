import 'package:flutter/material.dart';

import 'lorry_text.dart';

class RequiredLabel extends StatelessWidget {
  final String text;
  final double fontSize;

  const RequiredLabel({
    super.key,
    required this.text,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        LorryText(
          text: text,
          fontSize: fontSize,
        ),
        Text(
          ' *',
          style: TextStyle(
            color: Colors.red,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
