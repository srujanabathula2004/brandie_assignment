import 'package:flutter/widgets.dart';

class AppDimensions {
  AppDimensions._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double xxxxLarge = 40;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusPill = 25;

  static const double headerHeight = 95;
  static const double bottomNavHeight = 60;
  static const double postCardAspectRatio = 0.85;

  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 350);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration animationStep = Duration(milliseconds: 800);
  static const Duration loadingStepDuration = Duration(milliseconds: 1200);
  static const Duration loadingDialogDuration = Duration(seconds: 2);
  static const Duration splashDuration = Duration(seconds: 3);
}

class AppSpacing {
  static const SizedBox xs = SizedBox(height: AppDimensions.xs);
  static const SizedBox sm = SizedBox(height: AppDimensions.sm);
  static const SizedBox md = SizedBox(height: AppDimensions.md);
  static const SizedBox lg = SizedBox(height: AppDimensions.lg);
  static const SizedBox xl = SizedBox(height: AppDimensions.xl);
  static const SizedBox xxl = SizedBox(height: AppDimensions.xxl);

  static const SizedBox horizontalSm = SizedBox(width: AppDimensions.sm);
  static const SizedBox horizontalMd = SizedBox(width: AppDimensions.md);
  static const SizedBox horizontalLg = SizedBox(width: AppDimensions.lg);
}
