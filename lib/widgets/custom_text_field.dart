import 'package:flutter/material.dart';

import 'package:food_app/constants/app_text_style.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.borderRadius,
    this.prefix,
    this.hint,
  });

  final TextEditingController controller;
  final double borderRadius;
  final Widget? prefix;
  final Widget? hint;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,

      decoration: InputDecoration(
        hint: hint,
        hintStyle: AppTextStyle.hintText,
        prefix: prefix,
        filled: true,
        fillColor: Colors.white,
        border: InputBorder.none,
      ),
    );
  }
}
