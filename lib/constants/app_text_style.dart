import 'package:flutter/rendering.dart';
import 'package:food_app/constants/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart'; // Required for FontWeight and standard TextStyle properties

class AppTextStyle {
  // --- Splash Screen ---
  static final splashText = GoogleFonts.lobster(
    fontSize: 60,
    fontWeight: FontWeight.w400, // regular
    color: AppColors.textLight,
  );

  static final appbarMainText = GoogleFonts.lobster(
    fontSize: 45,
    fontWeight: FontWeight.w400, // regular
    color: AppColors.textDark,
  );

  static final appbarSloganText = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w500, // medium
    color: AppColors.textGrey,
  );

  // --- Input/Form ---
  static final hintText = GoogleFonts.roboto(
    fontSize: 18,
    fontWeight: FontWeight.w500, // medium
    color: AppColors.textDark,
  );

  // --- Chip/Filter ---
  static final chipFilterText = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w500, // medium
    color: AppColors.textDark,
  );

  // --- Card/List Items ---
  static final cardTitleText = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w600, // semiBold
    color: AppColors.textDark,
  );

  static final cardSubtitleText = cardTitleText.copyWith(
    fontWeight: FontWeight.w400, // regular
  );

  static final ratingText = cardTitleText.copyWith(fontWeight: FontWeight.w500);

  // --- Headings ---
  static final headingText = GoogleFonts.roboto(
    fontSize: 25,
    fontWeight: FontWeight.w600, // semiBold
    color: AppColors.textDark,
  );

  static final subHeadingText = headingText.copyWith(
    fontSize: 15,
    fontWeight: FontWeight.w500, // medium
  );

  // --- Body/Content ---
  static final bodyTextRegular = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400, // regular
    color: AppColors.textGrey,
  );

  static final bodyTextBold = GoogleFonts.poppins(
    fontSize: 30,
    fontWeight: FontWeight.w700, // bold
    color: AppColors.textDark,
  );

  // --- Features/Details ---
  static final addingFeatureText = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w500, // medium
    color: AppColors.textDark,
  );

  static final spicyCategoryText = addingFeatureText.copyWith(fontSize: 12);

  // --- Prices/Orders ---
  static final dollarText = GoogleFonts.roboto(
    fontSize: 22,
    fontWeight: FontWeight.w600, // semiBold
    color: AppColors.textDark,
  );

  static final orderText = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600, // semiBold
    color: AppColors.textDark,
  );

  static final portionText = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w500, // medium
    color: AppColors.textDark,
  );

  static final orderSummaryText = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600, // semiBold
    color: AppColors.textDark,
  );

  static final cashInfoText = GoogleFonts.roboto(
    fontSize: 18,
    fontWeight: FontWeight.w400, // regular
    color: AppColors.textGrey,
  );
}
