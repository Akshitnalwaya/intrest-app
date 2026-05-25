import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

enum CompoundingOption {
  noCompounding,
  oneMonth,
  threeMonths,
  sixMonths,
  oneYear,
  twoYear,
}

extension CompoundingOptionLabel on CompoundingOption {
  String get label => switch (this) {
        CompoundingOption.noCompounding => 'No Compounding',
        CompoundingOption.oneMonth => '1 Month',
        CompoundingOption.threeMonths => '3 Months',
        CompoundingOption.sixMonths => '6 Months',
        CompoundingOption.oneYear => '1 Year',
        CompoundingOption.twoYear => '2 Year',
      };

  /// Compounding periods per year (null = simple interest)
  double? get periodsPerYear => switch (this) {
        CompoundingOption.noCompounding => null,
        CompoundingOption.oneMonth => 12,
        CompoundingOption.threeMonths => 4,
        CompoundingOption.sixMonths => 2,
        CompoundingOption.oneYear => 1,
        CompoundingOption.twoYear => 0.5,
      };
}

void showCompoundingBottomSheet(
  BuildContext context, {
  required CompoundingOption current,
  required ValueChanged<CompoundingOption> onSelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    useRootNavigator: true,
    builder: (_) => _CompoundingBottomSheet(
      current: current,
      onSelected: onSelected,
    ),
  );
}

class _CompoundingBottomSheet extends HookWidget {
  const _CompoundingBottomSheet({
    required this.current,
    required this.onSelected,
  });

  final CompoundingOption current;
  final ValueChanged<CompoundingOption> onSelected;

  @override
  Widget build(BuildContext context) {
    final selected = useState(current);

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            // Options list — bordered container with dividers
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF0F0F0)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: CompoundingOption.values.map((option) {
                  final isSelected = selected.value == option;
                  final isFirst = option == CompoundingOption.values.first;
                  final isLast = option == CompoundingOption.values.last;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: () {
                          selected.value = option;
                          onSelected(option);
                          Navigator.of(context).pop();
                        },
                        borderRadius: BorderRadius.only(
                          topLeft: isFirst
                              ? const Radius.circular(16)
                              : Radius.zero,
                          topRight: isFirst
                              ? const Radius.circular(16)
                              : Radius.zero,
                          bottomLeft: isLast
                              ? const Radius.circular(16)
                              : Radius.zero,
                          bottomRight: isLast
                              ? const Radius.circular(16)
                              : Radius.zero,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                option.label,
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: isSelected
                                      ? PrimaryBrand.s500
                                      : const Color(0xFF6B7280),
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                              _RadioCircle(selected: isSelected),
                            ],
                          ),
                        ),
                      ),
                      if (!isLast)
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: Color(0xFFF0F0F0),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RadioCircle extends StatelessWidget {
  const _RadioCircle({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? PrimaryBrand.s500 : Colors.transparent,
        border: Border.all(
          color: selected ? PrimaryBrand.s500 : const Color(0xFFCCCCCC),
          width: 2,
        ),
      ),
      child: selected
          ? const Icon(Icons.circle, color: Colors.white, size: 10)
          : null,
    );
  }
}
