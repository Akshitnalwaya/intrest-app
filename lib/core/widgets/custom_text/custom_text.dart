import 'package:flutter/material.dart';
import 'custom_text_constants.dart';

export 'custom_text_constants.dart';

/// App-wide text widget. Always use this instead of raw [Text].
///
/// Example:
/// ```dart
/// CustomText(
///   text: 'Hello',
///   type: TypographyType.body1,
///   weight: FontWeightType.medium,
///   color: AppColors.white,
/// )
/// ```
class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.type,
    required this.weight,
    required this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.style,
    this.decoration,
    this.decorationColor,
  });

  final String text;
  final TypographyType type;
  final FontWeightType weight;
  final Color color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;

  /// Optional one-off overrides applied on top of the resolved style.
  final TextStyle? style;
  final TextDecoration? decoration;
  final Color? decorationColor;

  TextStyle _resolvedStyle() {
    final base = CustomTextStyles.styles[type]?[weight] ??
        CustomTextStyles.styles[TypographyType.body2]![FontWeightType.regular]!;

    return base.copyWith(
      color: color,
      decoration: decoration,
      decorationColor: decorationColor,
    ).merge(style);
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: _resolvedStyle(),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
    );
  }
}
