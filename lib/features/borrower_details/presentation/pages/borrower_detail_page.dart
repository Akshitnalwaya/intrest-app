import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import '../widgets/borrower_app_bar.dart';
import '../widgets/reminder_card.dart';
import '../widgets/transaction_list_header.dart';
import '../widgets/transaction_item.dart';
import '../widgets/bottom_action_bar.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';

class BorrowerDetailPage extends StatelessWidget {
  const BorrowerDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const BorrowerAppBar(
              name: 'John Jacob',
              interestRate: '10% per Month',
              initials: 'J',
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ReminderCard(
                      dateText: '20 May 2026, Wednesday',
                    ),
                    SizedBox(height: 24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: 'All Calculation',
                            type: TypographyType.body1,
                            weight: FontWeightType.medium,
                            color: PrimaryText.s900,
                          ),
                          Icon(
                            Icons.arrow_forward,
                            color: PrimaryText.s900,
                            size: 20.sp,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    const TransactionListHeader(),
                    // Mock data
                    const TransactionItem(
                      date: '3 May, 2026',
                      duration: '10 Days',
                      gaveAmount: '₹ 50,000',
                      gotAmount: '₹ 500',
                      isGaveHighlight: true,
                    ),
                    const TransactionItem(
                      date: '17 Apr, 2026',
                      duration: '15 Days',
                      gaveAmount: '',
                      gotAmount: '₹ 70,000',
                      isGotHighlight: true,
                    ),
                    const TransactionItem(
                      date: '30 Mar, 2026',
                      duration: '1 Month',
                      gaveAmount: '₹ 50,000',
                      gotAmount: '',
                      isGaveHighlight: true,
                    ),
                    SizedBox(height: 100.h), // padding for bottom action bar
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomActionBar(),
    );
  }
}
