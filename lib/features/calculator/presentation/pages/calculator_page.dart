import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/dimensions/app_dimensions.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../../../../core/widgets/app_bar/custom_app_bar.dart';
import '../widgets/calculation_result_card.dart';
import '../widgets/compounding_bottom_sheet.dart';
import '../widgets/duration_unit_bottom_sheet.dart';

enum _TimePeriodMode { duration, dates }

class CalculatorPage extends HookWidget {
  const CalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final amountController = useTextEditingController();
    final rateController = useTextEditingController();
    final durationController = useTextEditingController();

    final compounding = useState(CompoundingOption.noCompounding);
    final timePeriodMode = useState(_TimePeriodMode.duration);
    final durationUnit = useState(DurationUnit.days);
    final fromDate = useState<DateTime?>(null);
    final toDate = useState<DateTime?>(null);
    final result = useState<CalculationResult?>(null);

    final dateFmt = DateFormat('dd/MM/yyyy');

    Future<void> pickDate(bool isFrom) async {
      final initial = isFrom
          ? (fromDate.value ?? DateTime.now())
          : (toDate.value ?? DateTime.now());

      final picked = await showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
        builder: (ctx, child) => Theme(
          data: Theme.of(ctx).copyWith(
            colorScheme: ColorScheme.light(
              primary: PrimaryBrand.s500,
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        ),
      );

      if (picked != null) {
        if (isFrom) {
          fromDate.value = picked;
        } else {
          toDate.value = picked;
        }
      }
    }

    void calculate() {
      final principal = double.tryParse(amountController.text.trim());
      final rate = double.tryParse(rateController.text.trim());

      if (principal == null || principal <= 0) return;
      if (rate == null || rate <= 0) return;

      double months;
      String method;
      String durationLabel;

      if (timePeriodMode.value == _TimePeriodMode.dates) {
        if (fromDate.value == null || toDate.value == null) return;
        final days =
            toDate.value!.difference(fromDate.value!).inDays.abs();
        months = days / 30;
        method = 'Based on Dates';
        durationLabel =
            '($days Days / 30 Days) = ${months.toStringAsFixed(2)} Months';
      } else {
        final dur = double.tryParse(durationController.text.trim());
        if (dur == null || dur <= 0) return;
        if (durationUnit.value == DurationUnit.days) {
          months = dur / 30;
          durationLabel =
              '(${dur.toInt()} Days / 30 Days) = ${months.toStringAsFixed(2)} Months';
        } else {
          months = dur;
          durationLabel = '${dur.toInt()} Month(s)';
        }
        method = 'Based on Duration';
      }

      double interest;
      final n = compounding.value.periodsPerYear;

      if (n == null) {
        // Simple interest: I = P × (R/100) × months
        interest = principal * (rate / 100) * months;
      } else {
        // Compound interest: A = P × (1 + r/n)^(n×t), t in years
        final t = months / 12;
        final a = principal * _pow(1 + (rate / 100) / n, n * t);
        interest = a - principal;
      }

      result.value = CalculationResult(
        principalAmount: principal,
        interestAmount: double.parse(interest.toStringAsFixed(2)),
        totalAmount: double.parse((principal + interest).toStringAsFixed(2)),
        method: method,
        durationLabel: durationLabel,
      );
    }

    void reset() {
      amountController.clear();
      rateController.clear();
      durationController.clear();
      compounding.value = CompoundingOption.noCompounding;
      timePeriodMode.value = _TimePeriodMode.duration;
      durationUnit.value = DurationUnit.days;
      fromDate.value = null;
      toDate.value = null;
      result.value = null;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
        context,
        title: 'Interest Calculator',
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingM,
          AppDimensions.paddingS,
          AppDimensions.paddingM,
          100,
        ),
        child: result.value != null
            ? CalculationResultCard(result: result.value!, onReset: reset)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Amount
                  _FieldLabel('Amount'),
                  const SizedBox(height: 8),
                  _InputField(
                    controller: amountController,
                    hint: 'Enter your Amount',
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d*')),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Interest Rate
                  _FieldLabel('Interest Rate'),
                  const SizedBox(height: 8),
                  _InputField(
                    controller: rateController,
                    hint: 'Enter your Interest Rate',
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d*')),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Compounding
                  _FieldLabel('Compounding'),
                  const SizedBox(height: 8),
                  _DropdownField(
                    value: compounding.value.label,
                    onTap: () => showCompoundingBottomSheet(
                      context,
                      current: compounding.value,
                      onSelected: (v) => compounding.value = v,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Time Period toggle
                  Text(
                    'Time Period',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: PrimaryText.s500,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _TimePeriodToggle(
                    mode: timePeriodMode.value,
                    onChanged: (m) {
                      timePeriodMode.value = m;
                      durationController.clear();
                      fromDate.value = null;
                      toDate.value = null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Duration / Dates input
                  _FieldLabel(
                    timePeriodMode.value == _TimePeriodMode.duration
                        ? 'Duration'
                        : 'Date Range',
                  ),
                  const SizedBox(height: 8),
                  if (timePeriodMode.value == _TimePeriodMode.duration)
                    _DurationField(
                      controller: durationController,
                      unit: durationUnit.value,
                      onUnitTap: () => showDurationUnitBottomSheet(
                        context,
                        current: durationUnit.value,
                        onSelected: (u) => durationUnit.value = u,
                      ),
                    )
                  else
                    _DateRangeField(
                      fromDate: fromDate.value,
                      toDate: toDate.value,
                      formatter: dateFmt,
                      onFromTap: () => pickDate(true),
                      onToTap: () => pickDate(false),
                    ),
                ],
              ),
      ),
      bottomNavigationBar: result.value == null
          ? Padding(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.paddingM,
                0,
                AppDimensions.paddingM,
                MediaQuery.of(context).padding.bottom + 16,
              ),
              child: SizedBox(
                height: AppDimensions.buttonHeightL,
                child: ElevatedButton(
                  onPressed: calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PrimaryBrand.s500,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          AppDimensions.radiusCircular),
                    ),
                  ),
                  child: Text(
                    'Calculate',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

// ─── helpers ────────────────────────────────────────────────────────────────

double _pow(double base, double exp) {
  if (exp == 0) return 1;
  return base == 0 ? 0 : double.parse(
    (base * _pow(base, exp - 1)).toStringAsFixed(10),
  );
}

// ─── small widgets ───────────────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.bodySmall.copyWith(color: PrimaryText.s300),
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.inputFormatters,
  });

  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: AppTextStyles.bodyMedium.copyWith(color: PrimaryText.s500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            AppTextStyles.bodyMedium.copyWith(color: PrimaryText.s100),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
            horizontal: 16, vertical: 17),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          borderSide: const BorderSide(color: Color(0xFFE9EDF1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          borderSide: const BorderSide(color: Color(0xFFE9EDF1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          borderSide: const BorderSide(color: PrimaryBrand.s500, width: 1.5),
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({required this.value, required this.onTap});

  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          border: Border.all(color: const Color(0xFFE9EDF1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(
                color: PrimaryText.s300,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down_rounded,
                color: PrimaryText.s300, size: 20),
          ],
        ),
      ),
    );
  }
}

class _TimePeriodToggle extends StatelessWidget {
  const _TimePeriodToggle({
    required this.mode,
    required this.onChanged,
  });

  final _TimePeriodMode mode;
  final ValueChanged<_TimePeriodMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(color: const Color(0xFFE9EDF1)),
      ),
      padding: const EdgeInsets.all(6),
      child: Row(
        children: [
          _ToggleOption(
            label: 'Dates',
            isActive: mode == _TimePeriodMode.dates,
            onTap: () => onChanged(_TimePeriodMode.dates),
          ),
          _ToggleOption(
            label: 'Duration',
            isActive: mode == _TimePeriodMode.duration,
            onTap: () => onChanged(_TimePeriodMode.duration),
          ),
        ],
      ),
    );
  }
}

class _ToggleOption extends StatelessWidget {
  const _ToggleOption({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isActive ? PrimaryBrand.s500 : Colors.transparent,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFF1A1C1E).withValues(alpha: 0.08),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTextStyles.labelLarge.copyWith(
              color: isActive ? Colors.white : PrimaryText.s300,
              fontWeight:
                  isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _DurationField extends StatelessWidget {
  const _DurationField({
    required this.controller,
    required this.unit,
    required this.onUnitTap,
  });

  final TextEditingController controller;
  final DurationUnit unit;
  final VoidCallback onUnitTap;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: AppTextStyles.bodyMedium.copyWith(color: PrimaryText.s500),
      decoration: InputDecoration(
        hintText: 'Enter Duration',
        hintStyle:
            AppTextStyles.bodyMedium.copyWith(color: PrimaryText.s100),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          borderSide: const BorderSide(color: Color(0xFFE9EDF1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          borderSide: const BorderSide(color: Color(0xFFE9EDF1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          borderSide: const BorderSide(
              color: PrimaryBrand.s500, width: 1.5),
        ),
        suffixIcon: GestureDetector(
          onTap: onUnitTap,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: PrimaryBrand.s300),
              borderRadius: BorderRadius.circular(AppDimensions.radiusCircular),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  unit.label,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: PrimaryBrand.s500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(Icons.keyboard_arrow_down_rounded,
                    color: PrimaryBrand.s500, size: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DateRangeField extends StatelessWidget {
  const _DateRangeField({
    required this.fromDate,
    required this.toDate,
    required this.formatter,
    required this.onFromTap,
    required this.onToTap,
  });

  final DateTime? fromDate;
  final DateTime? toDate;
  final DateFormat formatter;
  final VoidCallback onFromTap;
  final VoidCallback onToTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _DatePickerBox(
            label: fromDate != null ? formatter.format(fromDate!) : 'From',
            hasValue: fromDate != null,
            onTap: onFromTap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _DatePickerBox(
            label: toDate != null ? formatter.format(toDate!) : 'To',
            hasValue: toDate != null,
            onTap: onToTap,
          ),
        ),
      ],
    );
  }
}

class _DatePickerBox extends StatelessWidget {
  const _DatePickerBox({
    required this.label,
    required this.hasValue,
    required this.onTap,
  });

  final String label;
  final bool hasValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusL),
          border: Border.all(color: const Color(0xFFE9EDF1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: hasValue ? PrimaryText.s500 : PrimaryText.s100,
              ),
            ),
            const Icon(Icons.calendar_today_outlined,
                size: 16, color: PrimaryText.s200),
          ],
        ),
      ),
    );
  }
}
