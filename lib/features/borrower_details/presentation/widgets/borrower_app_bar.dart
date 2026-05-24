import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';
import 'package:go_router/go_router.dart';

class BorrowerAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String name;
  final String interestRate;
  final String initials;

  const BorrowerAppBar({
    super.key,
    required this.name,
    required this.interestRate,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10.h, bottom: 10.h, left: 16.w, right: 16.w),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (context.canPop()) {
                context.pop();
              }
            },
            child: Icon(Icons.arrow_back_ios_new, size: 20.sp, color: PrimaryText.s900),
          ),
          SizedBox(width: 12.w),
          CircleAvatar(
            radius: 20.r,
            backgroundColor: PrimaryBrand.s500,
            child: CustomText(
              text: initials,
              type: TypographyType.title,
              weight: FontWeightType.medium,
              color: AppColors.white,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(
                  text: name,
                  type: TypographyType.body1,
                  weight: FontWeightType.medium,
                  color: PrimaryText.s900,
                ),
                CustomText(
                  text: interestRate,
                  type: TypographyType.caption,
                  weight: FontWeightType.regular,
                  color: PrimaryText.s300,
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              border: Border.all(color: AppColors.divider.withOpacity(0.2)),
            ),
            child: Icon(Icons.phone_outlined, size: 20.sp, color: PrimaryText.s900),
          ),
          SizedBox(width: 10.w),
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              border: Border.all(color: AppColors.divider.withOpacity(0.2)),
            ),
            child: Icon(Icons.more_vert, size: 20.sp, color: PrimaryText.s900),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(68.h);
}
