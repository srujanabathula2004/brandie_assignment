import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTypography {
  AppTypography._();

  static TextStyle _base({
    required double fontSize,
    required FontWeight fontWeight,
    Color color = AppColors.textPrimary,
    double letterSpacing = 0,
    double height = 1.4,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle get headlineLarge =>
      _base(fontSize: 24, fontWeight: FontWeight.w700);

  static TextStyle get headlineMedium =>
      _base(fontSize: 20, fontWeight: FontWeight.w600);

  static TextStyle get titleLarge =>
      _base(fontSize: 18, fontWeight: FontWeight.w600);

  static TextStyle get titleMedium =>
      _base(fontSize: 16, fontWeight: FontWeight.w600);

  static TextStyle get bodyLarge =>
      _base(fontSize: 14, fontWeight: FontWeight.w400);

  static TextStyle get bodyMedium =>
      _base(fontSize: 13, fontWeight: FontWeight.w400);

  static TextStyle get bodySmall =>
      _base(fontSize: 12, fontWeight: FontWeight.w400);

  static TextStyle get caption => _base(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static TextStyle get labelLarge =>
      _base(fontSize: 14, fontWeight: FontWeight.w600);

  static TextStyle get labelMedium =>
      _base(fontSize: 12, fontWeight: FontWeight.w500);

  static TextStyle get tabActive => _base(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.tabActive,
  );

  static TextStyle get tabInactive => _base(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.tabInactive,
  );

  static TextStyle get white =>
      _base(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white);

  static TextStyle get whiteCaption =>
      _base(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.white);
}
