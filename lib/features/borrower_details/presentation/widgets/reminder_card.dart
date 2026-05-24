import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';

class ReminderCard extends StatelessWidget {
  final String dateText;

  const ReminderCard({
    super.key,
    required this.dateText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: PrimaryBrand.s100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.alarm, size: 16.sp, color: PrimaryText.s500),
              SizedBox(width: 8.w),
              CustomText(
                text: 'My Reminder',
                type: TypographyType.body2,
                weight: FontWeightType.medium,
                color: PrimaryText.s500,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          CustomText(
            text: dateText,
            type: TypographyType.title,
            weight: FontWeightType.medium,
            color: PrimaryText.s900,
          ),
          SizedBox(height: 16.h),
          SizedBox(
            width: double.infinity,
            height: 48.h,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: PrimaryBrand.s500,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.r),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'View',
                    type: TypographyType.body1,
                    weight: FontWeightType.medium,
                    color: AppColors.white,
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_forward, size: 18.sp, color: AppColors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
