import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/dimensions/app_dimensions.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

const _monthNames = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

void showCalendarBottomSheet(
  BuildContext context, {
  required DateTime? selected,
  required ValueChanged<DateTime> onSelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    useRootNavigator: true,
    builder: (_) => _CalendarBottomSheet(
      selected: selected,
      onSelected: onSelected,
    ),
  );
}

class _CalendarBottomSheet extends HookWidget {
  const _CalendarBottomSheet({
    required this.selected,
    required this.onSelected,
  });

  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final displayMonth = useState(
      selected != null
          ? DateTime(selected!.year, selected!.month)
          : DateTime(now.year, now.month),
    );
    final selectedDate = useState<DateTime?>(selected);

    final year = displayMonth.value.year;
    final month = displayMonth.value.month;

    // Build calendar cells — week starts Monday
    final firstDay = DateTime(year, month, 1);
    final startOffset = firstDay.weekday - 1; // Mon=0 … Sun=6
    final daysInMonth = DateTime(year, month + 1, 0).day;

    final cells = <DateTime?>[
      ...List<DateTime?>.filled(startOffset, null),
      ...List.generate(daysInMonth, (i) => DateTime(year, month, i + 1)),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final rowCount = cells.length ~/ 7;

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Color(0x66000000),
              blurRadius: 40,
              offset: Offset(0, -16),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Month navigation header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Month + year label
                Row(
                  children: [
                    Text(
                      '${_monthNames[month - 1]} $year',
                      style: AppTextStyles.titleMedium.copyWith(
                        color: PrimaryText.s500,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.keyboard_arrow_right_rounded,
                      color: PrimaryText.s300,
                      size: 20,
                    ),
                  ],
                ),
                // Prev / next buttons
                Row(
                  children: [
                    _NavButton(
                      icon: Icons.chevron_left_rounded,
                      onTap: () {
                        final cur = displayMonth.value;
                        displayMonth.value =
                            DateTime(cur.year, cur.month - 1);
                      },
                    ),
                    const SizedBox(width: 8),
                    _NavButton(
                      icon: Icons.chevron_right_rounded,
                      onTap: () {
                        final cur = displayMonth.value;
                        displayMonth.value =
                            DateTime(cur.year, cur.month + 1);
                      },
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Weekday header row
            Row(
              children: _weekdays.map((d) {
                return Expanded(
                  child: Center(
                    child: Text(
                      d,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: PrimaryText.s200,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),

            // Calendar grid rows
            ...List.generate(rowCount, (rowIdx) {
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  children: List.generate(7, (colIdx) {
                    final date = cells[rowIdx * 7 + colIdx];
                    if (date == null) {
                      return const Expanded(child: SizedBox.shrink());
                    }
                    final isSelected = selectedDate.value != null &&
                        date.year == selectedDate.value!.year &&
                        date.month == selectedDate.value!.month &&
                        date.day == selectedDate.value!.day;
                    final isToday = date.year == now.year &&
                        date.month == now.month &&
                        date.day == now.day;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          selectedDate.value = date;
                          onSelected(date);
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          height: 36,
                          margin: const EdgeInsets.symmetric(horizontal: 1),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? PrimaryBrand.s500
                                : Colors.transparent,
                            border: isToday && !isSelected
                                ? Border.all(
                                    color: PrimaryBrand.s300,
                                    width: 1,
                                  )
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '${date.day}',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : isToday
                                      ? PrimaryBrand.s500
                                      : PrimaryText.s500,
                              fontWeight: isSelected || isToday
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              );
            }),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE9EDF1)),
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
        ),
        child: Icon(
          icon,
          size: 18,
          color: PrimaryText.s400,
        ),
      ),
    );
  }
}
