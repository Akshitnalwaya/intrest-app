import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';

class TransactionListHeader extends StatelessWidget {
  const TransactionListHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.divider.withOpacity(0.2), width: 1),
          top: BorderSide(color: AppColors.divider.withOpacity(0.2), width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Center(
                child: CustomText(
                  text: 'Date',
                  type: TypographyType.body2,
                  weight: FontWeightType.medium,
                  color: PrimaryText.s500,
                ),
              ),
            ),
          ),
          Container(width: 1, height: 40.h, color: AppColors.divider.withOpacity(0.2)),
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Center(
                child: CustomText(
                  text: 'You Gave',
                  type: TypographyType.body2,
                  weight: FontWeightType.medium,
                  color: PrimaryText.s500,
                ),
              ),
            ),
          ),
          Container(width: 1, height: 40.h, color: AppColors.divider.withOpacity(0.2)),
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Center(
                child: CustomText(
                  text: 'You Got',
                  type: TypographyType.body2,
                  weight: FontWeightType.medium,
                  color: PrimaryText.s500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
