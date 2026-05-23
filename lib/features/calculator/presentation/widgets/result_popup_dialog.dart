import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/dimensions/app_dimensions.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import 'calculation_result_card.dart'; // To use CalculationResult

class ResultPopupDialog extends StatelessWidget {
  const ResultPopupDialog({
    required this.result,
    super.key,
  });

  final CalculationResult result;

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,##,###.##', 'en_IN');

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
      ),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Calculated Method',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: PrimaryText.s500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: Text(
                    result.method,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: PrimaryText.s300,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Duration',
              style: AppTextStyles.bodySmall.copyWith(color: PrimaryText.s200),
            ),
            Text(
              result.durationLabel,
              style: AppTextStyles.bodySmall.copyWith(color: PrimaryText.s300),
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),
            // Rows
            _ResultRow(
              label: 'Principal Amount',
              value: '₹${fmt.format(result.principalAmount)}',
            ),
            const SizedBox(height: 12),
            _ResultRow(
              label: 'Interest Amount',
              value: '₹${fmt.format(result.interestAmount)}',
            ),
            const SizedBox(height: 12),
            _ResultRow(
              label: 'Total Amount',
              value: '₹${fmt.format(result.totalAmount)}',
              isTotal: true,
            ),
            const SizedBox(height: 24),
            // Done button
            SizedBox(
              width: double.infinity,
              height: AppDimensions.buttonHeightM,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: PrimaryBrand.s500,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusCircular),
                  ),
                ),
                child: Text(
                  'Done',
                  style: AppTextStyles.labelLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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

class _ResultRow extends StatelessWidget {
  const _ResultRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: PrimaryText.s300,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            color: PrimaryText.s500,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
