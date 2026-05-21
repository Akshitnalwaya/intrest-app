import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle displayLarge = TextStyle(fontFamily: 'Inter', fontSize: 57.sp, fontWeight: FontWeight.w400, letterSpacing: -0.25, height: 1.12);
  static TextStyle displayMedium = TextStyle(fontFamily: 'Inter', fontSize: 45.sp, fontWeight: FontWeight.w400, height: 1.16);
  static TextStyle displaySmall = TextStyle(fontFamily: 'Inter', fontSize: 36.sp, fontWeight: FontWeight.w400, height: 1.22);

  static TextStyle headlineLarge = TextStyle(fontFamily: 'Inter', fontSize: 32.sp, fontWeight: FontWeight.w600, height: 1.25);
  static TextStyle headlineMedium = TextStyle(fontFamily: 'Inter', fontSize: 28.sp, fontWeight: FontWeight.w600, height: 1.29);
  static TextStyle headlineSmall = TextStyle(fontFamily: 'Inter', fontSize: 24.sp, fontWeight: FontWeight.w600, height: 1.33);

  static TextStyle titleLarge = TextStyle(fontFamily: 'Inter', fontSize: 22.sp, fontWeight: FontWeight.w500, height: 1.27);
  static TextStyle titleMedium = TextStyle(fontFamily: 'Inter', fontSize: 16.sp, fontWeight: FontWeight.w500, letterSpacing: 0.15, height: 1.50);
  static TextStyle titleSmall = TextStyle(fontFamily: 'Inter', fontSize: 14.sp, fontWeight: FontWeight.w500, letterSpacing: 0.1, height: 1.43);

  static TextStyle labelLarge = TextStyle(fontFamily: 'Inter', fontSize: 14.sp, fontWeight: FontWeight.w500, letterSpacing: 0.1, height: 1.43);
  static TextStyle labelMedium = TextStyle(fontFamily: 'Inter', fontSize: 12.sp, fontWeight: FontWeight.w500, letterSpacing: 0.5, height: 1.33);
  static TextStyle labelSmall = TextStyle(fontFamily: 'Inter', fontSize: 11.sp, fontWeight: FontWeight.w500, letterSpacing: 0.5, height: 1.45);

  static TextStyle bodyLarge = TextStyle(fontFamily: 'Inter', fontSize: 16.sp, fontWeight: FontWeight.w400, letterSpacing: 0.5, height: 1.50);
  static TextStyle bodyMedium = TextStyle(fontFamily: 'Inter', fontSize: 14.sp, fontWeight: FontWeight.w400, letterSpacing: 0.25, height: 1.43);
  static TextStyle bodySmall = TextStyle(fontFamily: 'Inter', fontSize: 12.sp, fontWeight: FontWeight.w400, letterSpacing: 0.4, height: 1.33);

  static TextStyle button = TextStyle(fontFamily: 'Inter', fontSize: 14.sp, fontWeight: FontWeight.w500, letterSpacing: 0.1, height: 1.43);
  static TextStyle caption = TextStyle(fontFamily: 'Inter', fontSize: 12.sp, fontWeight: FontWeight.w400, letterSpacing: 0.4, height: 1.33);
}
