// ignore_for_file: unused_element
// TODO: Uncomment and wire up when sort functionality is needed.
//
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
//
// import '../../../../core/theme/colors/app_colors.dart';
// import '../../../../core/theme/text_styles/app_text_styles.dart';
//
// enum TransactionSortOption {
//   newest,
//   oldest,
//   highestAmount,
//   lowestAmount,
// }
//
// extension TransactionSortOptionLabel on TransactionSortOption {
//   String get label => switch (this) {
//         TransactionSortOption.newest => 'Newest First',
//         TransactionSortOption.oldest => 'Oldest First',
//         TransactionSortOption.highestAmount => 'Highest Amount',
//         TransactionSortOption.lowestAmount => 'Lowest Amount',
//       };
// }
//
// void showTransactionSortBottomSheet(
//   BuildContext context, {
//   TransactionSortOption initialValue = TransactionSortOption.newest,
//   required ValueChanged<TransactionSortOption> onSelected,
// }) {
//   showModalBottomSheet<void>(
//     context: context,
//     backgroundColor: Colors.transparent,
//     isScrollControlled: true,
//     builder: (_) => _TransactionSortBottomSheet(
//       initialValue: initialValue,
//       onSelected: onSelected,
//     ),
//   );
// }
//
// class _TransactionSortBottomSheet extends HookWidget {
//   const _TransactionSortBottomSheet({
//     required this.initialValue,
//     required this.onSelected,
//   });
//
//   final TransactionSortOption initialValue;
//   final ValueChanged<TransactionSortOption> onSelected;
//
//   @override
//   Widget build(BuildContext context) {
//     final selected = useState(initialValue);
//
//     return Container(
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             margin: const EdgeInsets.only(top: 12),
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: const Color(0xFFE0E0E0),
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(height: 8),
//           ...TransactionSortOption.values.map((option) {
//             final isSelected = selected.value == option;
//             return Column(
//               children: [
//                 InkWell(
//                   onTap: () {
//                     selected.value = option;
//                     onSelected(option);
//                     Navigator.of(context).pop();
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 18,
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           option.label,
//                           style: AppTextStyles.bodyLarge.copyWith(
//                             color: isSelected
//                                 ? PrimaryBrand.s500
//                                 : const Color(0xFF555555),
//                             fontWeight: isSelected
//                                 ? FontWeight.w600
//                                 : FontWeight.w400,
//                           ),
//                         ),
//                         _RadioCircle(selected: isSelected),
//                       ],
//                     ),
//                   ),
//                 ),
//                 if (option != TransactionSortOption.values.last)
//                   const Divider(height: 1, indent: 20, endIndent: 20),
//               ],
//             );
//           }),
//           SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
//         ],
//       ),
//     );
//   }
// }
//
// class _RadioCircle extends StatelessWidget {
//   const _RadioCircle({required this.selected});
//
//   final bool selected;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 24,
//       height: 24,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: selected ? PrimaryBrand.s500 : Colors.transparent,
//         border: Border.all(
//           color: selected ? PrimaryBrand.s500 : const Color(0xFFCCCCCC),
//           width: 2,
//         ),
//       ),
//       child: selected
//           ? const Icon(Icons.circle, color: Colors.white, size: 10)
//           : null,
//     );
//   }
// }
