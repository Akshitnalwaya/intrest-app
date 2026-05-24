import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:money_interest/core/router/app_routes.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';

class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 12.h, bottom: 24.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            offset: const Offset(0, -4),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(239, 68, 68, 0.15),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                  ),
                  BoxShadow(
                    color: Color.fromRGBO(28, 28, 30, 0.05),
                    offset: Offset(0, 4),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {                                                                     
      context.push(
        AppRoutes.personalDetail,                                                       
        extra: {                                            
          'isGot': false,
          'personName': 'John Jacob',
          'interestRate': '10% per Month',
          'amount': '₹50,000',                                                          
          'interestAddedText': '',
          'date': '',                                                                   
          'principalAmount': '',                            
          'interestAmount': '',                                                         
        },
      );                                                                                
    },    
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_upward, size: 16.sp, color: AppColors.white),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: 'Gave',
                      type: TypographyType.body2,
                      weight: FontWeightType.medium,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Container(
            height: 48.h,
            width: 48.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.divider.withOpacity(0.2)),
            ),
            child: Center(
              child: Icon(Icons.close, size: 24.sp, color: PrimaryText.s900),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(34, 197, 94, 0.15),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                  ),
                  BoxShadow(
                    color: Color.fromRGBO(28, 28, 30, 0.05),
                    offset: Offset(0, 4),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: 'Got',
                      type: TypographyType.body2,
                      weight: FontWeightType.medium,
                      color: AppColors.white,
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_downward, size: 16.sp, color: AppColors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
