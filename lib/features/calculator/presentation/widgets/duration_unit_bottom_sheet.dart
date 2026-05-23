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
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 4),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ...DurationUnit.values.map((unit) {
            final isSelected = selected.value == unit;
            return Column(
              children: [
                InkWell(
                  onTap: () {
                    selected.value = unit;
                    onSelected(unit);
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          unit.label,
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: isSelected
                                ? PrimaryBrand.s500
                                : const Color(0xFF555555),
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
                if (unit != DurationUnit.values.last)
                  const Divider(height: 1, indent: 20, endIndent: 20),
              ],
            );
          }),
            const SizedBox(height: 8),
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
