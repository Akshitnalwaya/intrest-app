import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/dimensions/app_dimensions.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class CalculationResult {
  const CalculationResult({
    required this.principalAmount,
    required this.interestAmount,
    required this.totalAmount,
    required this.method,
    required this.durationLabel,
  });

  final double principalAmount;
  final double interestAmount;
  final double totalAmount;
  final String method;
  final String durationLabel;
}

class CalculationResultCard extends StatelessWidget {
  const CalculationResultCard({
    required this.result,
    required this.onReset,
    super.key,
  });

  final CalculationResult result;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,##,###.##', 'en_IN');

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      child: Column(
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
          // Reset button
          SizedBox(
            width: double.infinity,
            height: AppDimensions.buttonHeightM,
            child: ElevatedButton.icon(
              onPressed: onReset,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset Calculation'),
              style: ElevatedButton.styleFrom(
                backgroundColor: PrimaryBrand.s500,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusCircular),
                ),
                textStyle: AppTextStyles.labelLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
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
