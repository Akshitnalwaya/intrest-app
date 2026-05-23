import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

enum DurationUnit { days, month }

extension DurationUnitLabel on DurationUnit {
  String get label => switch (this) {
        DurationUnit.days => 'Days',
        DurationUnit.month => 'Month',
      };
}

void showDurationUnitBottomSheet(
  BuildContext context, {
  required DurationUnit current,
  required ValueChanged<DurationUnit> onSelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    useRootNavigator: true,
    builder: (_) => _DurationUnitBottomSheet(
      current: current,
      onSelected: onSelected,
    ),
  );
}

class _DurationUnitBottomSheet extends HookWidget {
  const _DurationUnitBottomSheet({
    required this.current,
    required this.onSelected,
  });

  final DurationUnit current;
  final ValueChanged<DurationUnit> onSelected;

  @override
  Widget build(BuildContext context) {
    final selected = useState(current);

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 12, bottom: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Options — gap-based, no dividers
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                children: DurationUnit.values.map((unit) {
                  final isSelected = selected.value == unit;
                  final isLast = unit == DurationUnit.values.last;
                  return Column(
                    children: [
                      _OptionRow(
                        label: unit.label,
                        isSelected: isSelected,
                        onTap: () {
                          selected.value = unit;
                          onSelected(unit);
                          Navigator.of(context).pop();
                        },
                      ),
                      if (!isLast) const SizedBox(height: 16),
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

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyLarge.copyWith(
              color: isSelected ? PrimaryBrand.s500 : PrimaryText.s500,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          _RadioCircle(selected: isSelected),
        ],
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
      width: 22,
      height: 22,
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
