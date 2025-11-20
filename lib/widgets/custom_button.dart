import 'package:flutter/material.dart';
import 'package:food_app/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.content,
    this.onPressed,
    this.height,
    this.borderRadius,
    this.width,
  });
  //
  final Widget content;

  final void Function()? onPressed;

  final double? height;
  final double? width;
  final double? borderRadius;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 150,
      height: 70,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 24),
          ),
          backgroundColor: AppColors.itemBackground,
        ),
        child: content,
      ),
    );
  }
}
