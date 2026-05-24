import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_interest/core/theme/colors/app_colors.dart';
import 'package:money_interest/core/utils/services/safepop.dart';
import 'package:money_interest/core/widgets/custom_text/custom_text.dart';

/// Green used for "You got" variant — AppBar background.
const Color _kGotAppBarColor = Color(0xFF107C41);

/// Green used for "You got" variant — borders, icons, text accents.
const Color _kGotAccentColor = Color(0xFF3D8C62);

class PersonalDetailPage extends HookWidget {
  const PersonalDetailPage({
    super.key,
    required this.isGot,
    required this.personName,
    required this.interestRate,
    required this.amount,
    required this.interestAddedText,
    required this.date,
    required this.principalAmount,
    required this.interestAmount,
  });

  /// true  → "You got from [personName]"  — green theme
  /// false → "You gave to [personName]"   — red theme
  final bool isGot;
  final String personName;
  final String interestRate;
  final String amount;

  /// e.g. "18.20 added till 12/05/2026"
  final String interestAddedText;

  /// e.g. "12 May, 2026"
  final String date;

  /// e.g. "₹481.77"
  final String principalAmount;

  /// e.g. "₹18.23"
  final String interestAmount;

  @override
  Widget build(BuildContext context) {
    final selectedPayment = useState<String>('Gold');
    final noteController = useTextEditingController();
    final weightController = useTextEditingController(text: '10 grams');

    final Color appBarColor = isGot ? _kGotAppBarColor : AppColors.error;
    final Color accentColor = isGot ? _kGotAccentColor : AppColors.error;
    final Color lightBg = appBarColor.withOpacity(0.1);
    final Color chipBg = appBarColor.withOpacity(0.05);

    final String title =
        isGot ? 'You got from $personName' : 'You gave to $personName';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // ── App Bar ──────────────────────────────────────────────────────
          _AppBarSection(
            title: title,
            backgroundColor: appBarColor,
            onBack: () => safePop(context),
          ),

          // ── Interest Rate Banner ─────────────────────────────────────────
          Container(
            width: double.infinity,
            height: 37.h,
            color: lightBg,
            alignment: Alignment.center,
            child: CustomText(
              text: interestRate,
              type: TypographyType.body2,
              weight: FontWeightType.medium,
              color: PrimaryText.s300,
            ),
          ),

          // ── Scrollable Content ───────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
                bottom: 24.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),

                  // Amount section — centered
                  Center(
                    child: Column(
                      children: [
                        CustomText(
                          text: 'AMOUNT',
                          type: TypographyType.label,
                          weight: FontWeightType.semiBold,
                          color: PrimaryText.s300,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          amount,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 36.sp,
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                            height: 1.5,
                            letterSpacing: 0.25,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // "18.20 added till …" subtitle
                  SizedBox(
                    width: double.infinity,
                    child: CustomText(
                      text: interestAddedText,
                      type: TypographyType.body2,
                      weight: FontWeightType.regular,
                      color: PrimaryText.s200,
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 23.h),

                  // Date chip — centered
                  Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: accentColor, width: 1),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 14.sp,
                            color: accentColor,
                          ),
                          SizedBox(width: 6.w),
                          CustomText(
                            text: date,
                            type: TypographyType.label,
                            weight: FontWeightType.medium,
                            color: accentColor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Principal Amount — read-only labelled field
                  _LabelledField(
                    label: 'Principal Amount',
                    value: principalAmount,
                    icon: Icons.credit_card_outlined,
                    accentColor: accentColor,
                  ),

                  SizedBox(height: 12.h),

                  // Interest Amount — read-only labelled field
                  _LabelledField(
                    label: 'Interest Amount',
                    value: interestAmount,
                    icon: Icons.monetization_on_outlined,
                    accentColor: accentColor,
                  ),

                  SizedBox(height: 16.h),

                  // Payment type
                  CustomText(
                    text: 'Payment type',
                    type: TypographyType.body2,
                    weight: FontWeightType.medium,
                    color: PrimaryText.s500,
                  ),
                  SizedBox(height: 8.h),
                  _PaymentTypeRow(
                    selected: selectedPayment.value,
                    accentColor: accentColor,
                    onSelect: (v) => selectedPayment.value = v,
                  ),

                  SizedBox(height: 16.h),

                  // Weight — editable labelled field
                  _EditableLabelledField(
                    label: 'Weight',
                    icon: Icons.balance_outlined,
                    controller: weightController,
                    accentColor: accentColor,
                  ),

                  SizedBox(height: 16.h),

                  // Note (Optional)
                  CustomText(
                    text: 'Note (Optional)',
                    type: TypographyType.body2,
                    weight: FontWeightType.medium,
                    color: PrimaryText.s500,
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: accentColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: noteController,
                      maxLines: 4,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14.sp,
                        color: PrimaryText.s500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter note',
                        hintStyle: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.sp,
                          color: PrimaryText.s100,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Photo
                  CustomText(
                    text: 'Photo',
                    type: TypographyType.body2,
                    weight: FontWeightType.medium,
                    color: PrimaryText.s500,
                  ),
                  SizedBox(height: 8.h),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 72.w,
                      height: 72.w,
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: accentColor.withOpacity(0.4),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 28.sp,
                        color: accentColor,
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),

          // ── Send Button ──────────────────────────────────────────────────
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appBarColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'Send',
                        type: TypographyType.body1,
                        weight: FontWeightType.medium,
                        color: AppColors.white,
                      ),
                      SizedBox(width: 6.w),
                      Icon(
                        Icons.arrow_forward,
                        size: 18.sp,
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Private sub-widgets
// ─────────────────────────────────────────────────────────────────────────────

class _AppBarSection extends StatelessWidget {
  const _AppBarSection({
    required this.title,
    required this.backgroundColor,
    required this.onBack,
  });

  final String title;
  final Color backgroundColor;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: backgroundColor,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              GestureDetector(
                onTap: onBack,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 20.sp,
                  color: AppColors.white,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: CustomText(
                  text: title,
                  type: TypographyType.subtitle,
                  weight: FontWeightType.bold,
                  color: AppColors.white,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Read-only field with a floating label, leading icon, and themed border.
class _LabelledField extends StatelessWidget {
  const _LabelledField({
    required this.label,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      controller: TextEditingController(text: value),
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: accentColor,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        labelText: label,
        labelStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12.sp,
          color: accentColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefixIcon: Padding(
          padding: EdgeInsets.only(left: 12.w, right: 8.w),
          child: Icon(icon, size: 18.sp, color: accentColor),
        ),
        prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: accentColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: accentColor, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 14.h,
        ),
      ),
    );
  }
}

/// Editable field with a floating label, leading icon, and themed border.
class _EditableLabelledField extends HookWidget {
  const _EditableLabelledField({
    required this.label,
    required this.icon,
    required this.controller,
    required this.accentColor,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: accentColor,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        labelText: label,
        labelStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12.sp,
          color: accentColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefixIcon: Padding(
          padding: EdgeInsets.only(left: 12.w, right: 8.w),
          child: Icon(icon, size: 18.sp, color: accentColor),
        ),
        prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: accentColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: accentColor, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 14.h,
        ),
      ),
    );
  }
}

class _PaymentTypeRow extends StatelessWidget {
  const _PaymentTypeRow({
    required this.selected,
    required this.accentColor,
    required this.onSelect,
  });

  final String selected;
  final Color accentColor;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    const options = ['Gold', 'Silver', 'Cheque'];
    return Row(
      children: options.map((option) {
        final isSelected = option == selected;
        return Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: GestureDetector(
            onTap: () => onSelect(option),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 8.h,
              ),
              decoration: BoxDecoration(
                color: isSelected ? accentColor : AppColors.white,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected ? accentColor : PrimaryText.s50,
                  width: 1,
                ),
              ),
              child: CustomText(
                text: option,
                type: TypographyType.body2,
                weight: FontWeightType.medium,
                color: isSelected ? AppColors.white : PrimaryText.s300,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
