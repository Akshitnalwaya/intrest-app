import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class TransactionDetail {
  const TransactionDetail({
    required this.interestRate,
    required this.receivedAmount,
    required this.totalAmount,
    required this.duration,
  });

  final String interestRate;
  final double receivedAmount;
  final double totalAmount;
  final String duration;
}

class TransactionData {
  const TransactionData({
    required this.id,
    required this.personName,
    required this.khataCount,
    required this.totalAmount,
    required this.isGet,
    this.details,
  });

  final String id;
  final String personName;
  final int khataCount;
  final double totalAmount;
  final bool isGet;
  final List<TransactionDetail>? details;
}

class TransactionItem extends StatelessWidget {
  const TransactionItem({
    required this.data,
    required this.isExpanded,
    required this.onToggle,
    super.key,
  });

  final TransactionData data;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Main row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                _InitialAvatar(name: data.personName),
                const SizedBox(width: 12),
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          data.personName,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: PrimaryText.s500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _KhataBadge(count: data.khataCount),
                    ],
                  ),
                ),
                if (!isExpanded)
                  Text(
                    '${data.isGet ? '+' : '-'} ₹${_fmt(data.totalAmount)}',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: data.isGet ? AppColors.success : AppColors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onToggle,
                  child: Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: PrimaryText.s300,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
          // Expanded detail rows
          if (isExpanded && data.details != null)
            ...data.details!.map(
              (detail) => _DetailRow(detail: detail, isGet: data.isGet),
            ),
        ],
      ),
    );
  }

  String _fmt(double amount) {
    final formatter = NumberFormat('#,##,###', 'en_IN');
    return formatter.format(amount.toInt());
  }
}

class _InitialAvatar extends StatelessWidget {
  const _InitialAvatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: PrimaryBrand.s800,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          name.isNotEmpty ? name[0].toUpperCase() : '?',
          style: AppTextStyles.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _KhataBadge extends StatelessWidget {
  const _KhataBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEF4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count khata',
        style: AppTextStyles.labelSmall.copyWith(
          color: PrimaryText.s300,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.detail, required this.isGet});

  final TransactionDetail detail;
  final bool isGet;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,##,###', 'en_IN');

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEEEF4)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  detail.interestRate,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: PrimaryText.s500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'You recieved ${formatter.format(detail.receivedAmount.toInt())}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: PrimaryText.s200,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isGet ? '+' : '-'} ₹${formatter.format(detail.totalAmount.toInt())}',
                style: AppTextStyles.titleSmall.copyWith(
                  color: isGet ? AppColors.success : AppColors.orange,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                detail.duration,
                style: AppTextStyles.bodySmall.copyWith(
                  color: PrimaryText.s200,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
