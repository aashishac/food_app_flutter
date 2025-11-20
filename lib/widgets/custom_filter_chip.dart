import 'package:flutter/material.dart';
import 'package:food_app/constants/app_colors.dart';
import 'package:food_app/constants/app_text_style.dart';

class CustomFilterChip extends StatelessWidget {
  const CustomFilterChip({
    super.key,
    required this.filterLabel,
    required this.isSelected,
  });

  /// Sets filter label text
  final String filterLabel;

  /// Checks for selected filter
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 27, vertical: 15),
      height: 50,
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary
            : const Color.fromARGB(125, 194, 195, 198),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        filterLabel,
        style: AppTextStyle.chipFilterText.copyWith(
          color: isSelected ? Colors.white : AppColors.textGrey,
        ),
      ),
    );
  }
}
