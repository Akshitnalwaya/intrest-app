import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum TypographyType {
  h1,        // 32sp — main screen headings
  h2,        // 28sp — section headings
  h3,        // 24sp — card headings
  title,     // 20sp — list titles, modal headings
  subtitle,  // 18sp — subtitles, emphasized labels
  body1,     // 16sp — primary body text
  body2,     // 14sp — secondary body text
  body3,     // 13sp — tertiary body text
  label,     // 12sp — tags, chips, small labels
  caption,   // 11sp — timestamps, footnotes
}

enum FontWeightType {
  bold,     // w700
  semiBold, // w600
  medium,   // w500
  regular,  // w400
}

class CustomTextStyles {
  CustomTextStyles._();

  static const String _fontFamily = 'Inter';

  static Map<TypographyType, Map<FontWeightType, TextStyle>> styles = {
    TypographyType.h1: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 32.sp, fontWeight: FontWeight.w700, height: 1.25),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 32.sp, fontWeight: FontWeight.w600, height: 1.25),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 32.sp, fontWeight: FontWeight.w500, height: 1.25),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 32.sp, fontWeight: FontWeight.w400, height: 1.25),
    },
    TypographyType.h2: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 28.sp, fontWeight: FontWeight.w700, height: 1.29),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 28.sp, fontWeight: FontWeight.w600, height: 1.29),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 28.sp, fontWeight: FontWeight.w500, height: 1.29),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 28.sp, fontWeight: FontWeight.w400, height: 1.29),
    },
    TypographyType.h3: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 24.sp, fontWeight: FontWeight.w700, height: 1.33),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 24.sp, fontWeight: FontWeight.w600, height: 1.33),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 24.sp, fontWeight: FontWeight.w500, height: 1.33),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 24.sp, fontWeight: FontWeight.w400, height: 1.33),
    },
    TypographyType.title: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 20.sp, fontWeight: FontWeight.w700, height: 1.40),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 20.sp, fontWeight: FontWeight.w600, height: 1.40),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 20.sp, fontWeight: FontWeight.w500, height: 1.40),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 20.sp, fontWeight: FontWeight.w400, height: 1.40),
    },
    TypographyType.subtitle: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 18.sp, fontWeight: FontWeight.w700, height: 1.44),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 18.sp, fontWeight: FontWeight.w600, height: 1.44),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 18.sp, fontWeight: FontWeight.w500, height: 1.44),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 18.sp, fontWeight: FontWeight.w400, height: 1.44),
    },
    TypographyType.body1: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 16.sp, fontWeight: FontWeight.w700, height: 1.50),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 16.sp, fontWeight: FontWeight.w600, height: 1.50),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 16.sp, fontWeight: FontWeight.w500, height: 1.50),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 16.sp, fontWeight: FontWeight.w400, height: 1.50),
    },
    TypographyType.body2: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 14.sp, fontWeight: FontWeight.w700, height: 1.43),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 14.sp, fontWeight: FontWeight.w600, height: 1.43),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 14.sp, fontWeight: FontWeight.w500, height: 1.43),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 14.sp, fontWeight: FontWeight.w400, height: 1.43),
    },
    TypographyType.body3: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 13.sp, fontWeight: FontWeight.w700, height: 1.46),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 13.sp, fontWeight: FontWeight.w600, height: 1.46),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 13.sp, fontWeight: FontWeight.w500, height: 1.46),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 13.sp, fontWeight: FontWeight.w400, height: 1.46),
    },
    TypographyType.label: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 12.sp, fontWeight: FontWeight.w700, height: 1.33),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 12.sp, fontWeight: FontWeight.w600, height: 1.33),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 12.sp, fontWeight: FontWeight.w500, height: 1.33),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 12.sp, fontWeight: FontWeight.w400, height: 1.33),
    },
    TypographyType.caption: {
      FontWeightType.bold: TextStyle(fontFamily: _fontFamily, fontSize: 11.sp, fontWeight: FontWeight.w700, height: 1.45),
      FontWeightType.semiBold: TextStyle(fontFamily: _fontFamily, fontSize: 11.sp, fontWeight: FontWeight.w600, height: 1.45),
      FontWeightType.medium: TextStyle(fontFamily: _fontFamily, fontSize: 11.sp, fontWeight: FontWeight.w500, height: 1.45),
      FontWeightType.regular: TextStyle(fontFamily: _fontFamily, fontSize: 11.sp, fontWeight: FontWeight.w400, height: 1.45),
    },
  };
}
