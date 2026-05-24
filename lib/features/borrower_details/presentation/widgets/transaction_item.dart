import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';

class TransactionItem extends StatelessWidget {
  final String date;
  final String duration;
  final String gaveAmount;
  final String gotAmount;
  final bool isGaveHighlight;
  final bool isGotHighlight;

  const TransactionItem({
    super.key,
    required this.date,
    required this.duration,
    required this.gaveAmount,
    required this.gotAmount,
    this.isGaveHighlight = false,
    this.isGotHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.divider.withOpacity(0.1), width: 1),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: date,
                    type: TypographyType.body2,
                    weight: FontWeightType.medium,
                    color: PrimaryBrand.s500,
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: AppColors.divider.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: CustomText(
                      text: duration,
                      type: TypographyType.caption,
                      weight: FontWeightType.regular,
                      color: PrimaryText.s300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(width: 1, color: AppColors.divider.withOpacity(0.1)),
          Expanded(
            flex: 2,
            child: Container(
              color: AppColors.error.withOpacity(0.1),
              child: Center(
                child: CustomText(
                  text: gaveAmount,
                  type: TypographyType.body2,
                  weight: FontWeightType.medium,
                  color: AppColors.error,
                ),
              ),
            ),
          ),
          Container(width: 1, color: AppColors.divider.withOpacity(0.1)),
          Expanded(
            flex: 2,
            child: Container(
              color: AppColors.success.withOpacity(0.1),
              child: Center(
                child: CustomText(
                  text: gotAmount,
                  type: TypographyType.body2,
                  weight: FontWeightType.medium,
                  color: AppColors.success,
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}
