import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SaudiPhoneField extends StatelessWidget {
  const SaudiPhoneField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      textAlign: TextAlign.start,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
        FilteringTextInputFormatter.allow(RegExp(r'^05\d*')),
      ],
      decoration: InputDecoration(
        hintText: "0512345678",
        hintStyle: const TextStyle(fontSize: 16, color: Colors.grey),
        prefixIcon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            '🇸🇦',
            style: TextStyle(fontSize: 30),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      style: const TextStyle(fontSize: 18, color: Colors.black),
    );
  }
}
