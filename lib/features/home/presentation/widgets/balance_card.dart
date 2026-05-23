import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/assets/asset_constants.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    required this.netBalance,
    required this.youllGet,
    required this.youllGive,
    required this.isVisible,
    required this.onToggleVisibility,
    super.key,
  });

  final double netBalance;
  final double youllGet;
  final double youllGive;
  final bool isVisible;
  final VoidCallback onToggleVisibility;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF4F46E5), // Primary/primary-500
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(28, 28, 30, 0.1),
            offset: Offset(0, 10),
            blurRadius: 20,
          ),
          BoxShadow(
            color: Color.fromRGBO(142, 87, 250, 0.08),
            offset: Offset(0, 20),
            blurRadius: 40,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Decorative blobs based on Figma
            Positioned(
              top: -50,
              right: -20,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 156,
                  height: 168,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(177, 138, 250, 0.15),
                    borderRadius: BorderRadius.circular(60),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -60,
              left: -20,
              child: Transform.rotate(
                angle: 0.8,
                child: Container(
                  width: 180,
                  height: 150,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(177, 138, 250, 0.1),
                    borderRadius: BorderRadius.circular(70),
                  ),
                ),
              ),
            ),
            
            // Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top section — Net Balance
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Net Balance',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                          GestureDetector(
                            onTap: onToggleVisibility,
                            child: Icon(
                              isVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isVisible ? _format(netBalance) : '₹ ••••••',
                        style: AppTextStyles.displaySmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),

                // Bottom section — YOU'LL GET / YOU'LL GIVE
                Container(
                  height: 81,
                  decoration: const BoxDecoration(
                    color: Color(0xFF3832A3), // Primary/primary-700
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    // Simulating inner shadows from Figma
                    border: Border(
                      top: BorderSide(
                        color: Color.fromRGBO(255, 255, 255, 0.15),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Inner shadow effect (Y: 4, Blur: 8)
                      Container(
                        height: 12,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.fromRGBO(0, 0, 0, 0.25),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(24),
                            topRight: Radius.circular(24),
                          ),
                        ),
                      ),
                      
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: _SummaryColumn(
                                label: "YOU'LL GET",
                                amount: youllGet,
                                labelColor: AppColors.success,
                                isVisible: isVisible,
                              ),
                            ),
                            VerticalDivider(
                              color: Colors.white.withValues(alpha: 0.2),
                              thickness: 1,
                              indent: 16,
                              endIndent: 16,
                            ),
                            Expanded(
                              child: _SummaryColumn(
                                label: "YOU'LL GIVE",
                                amount: youllGive,
                                labelColor: AppColors.orange,
                                isVisible: isVisible,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _format(double amount) {
    final formatter = NumberFormat('#,##,###', 'en_IN');
    return '₹${formatter.format(amount.toInt())}';
  }
}

class _SummaryColumn extends StatelessWidget {
  const _SummaryColumn({
    required this.label,
    required this.amount,
    required this.labelColor,
    required this.isVisible,
  });

  final String label;
  final double amount;
  final Color labelColor;
  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,##,###', 'en_IN');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: labelColor,
            letterSpacing: 0.6,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          isVisible ? '₹${formatter.format(amount.toInt())}' : '₹ •••••',
          style: AppTextStyles.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
