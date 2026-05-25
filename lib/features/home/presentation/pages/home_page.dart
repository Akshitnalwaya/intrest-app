import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../widgets/balance_card.dart';
import '../widgets/date_filter_bottom_sheet.dart';
import '../widgets/home_header.dart';
import '../widgets/transaction_item.dart';

const _filters = ['All', "You'll Get", "You'll Give", 'Closed'];

final _mockTransactions = [
  const TransactionData(
    id: '1',
    personName: 'Akshit Nalwaya',
    khataCount: 1,
    totalAmount: 50000,
    isGet: true,
  ),
  const TransactionData(
    id: '2',
    personName: 'John Jacob',
    khataCount: 1,
    totalAmount: 80000,
    isGet: true,
    details: [
      TransactionDetail(
        interestRate: '12% per month',
        receivedAmount: 70000,
        totalAmount: 80000,
        duration: '6 Months',
      ),
    ],
  ),
];

class HomePage extends HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final balanceVisible = useState(true);
    final selectedFilter = useState(0);
    final expandedId = useState<String?>(null);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          clipBehavior: Clip.none,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 16),
            HomeHeader(
              userName: 'Aadarsh Soni',
              avatarUrl: null,
              onSearchTap: () {},
              onMoreTap: () {},
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 184,
              child: BalanceCard(
                netBalance: 60000,
                youllGet: 50000,
                youllGive: 40000,
                isVisible: balanceVisible.value,
                onToggleVisibility: () =>
                    balanceVisible.value = !balanceVisible.value,
              ),
            ),
            const SizedBox(height: 14),
            const _PageDots(count: 2, activeIndex: 0),
            const SizedBox(height: 28),
            // Recent Activity header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity',
                  style: AppTextStyles.titleLarge.copyWith(
                    color: PrimaryText.s500,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: () => showDateFilterBottomSheet(
                    context,
                    onSelected: (_) {},
                  ),
                  child: Icon(Icons.filter_list, color: PrimaryText.s400, size: 22),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (i) {
                  final isActive = selectedFilter.value == i;
                  return Padding(
                    padding: EdgeInsets.only(right: i < _filters.length - 1 ? 10 : 0),
                    child: GestureDetector(
                      onTap: () => selectedFilter.value = i,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isActive ? PrimaryBrand.s500 : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: isActive
                              ? null
                              : Border.all(color: const Color(0xFFE4E4ED)),
                        ),
                        child: Text(
                          _filters[i],
                          style: AppTextStyles.labelMedium.copyWith(
                            color: isActive ? Colors.white : PrimaryText.s300,
                            fontWeight: isActive
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            // Transaction list
            ..._mockTransactions.map((tx) {
              final isExpanded = expandedId.value == tx.id;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TransactionItem(
                  data: tx,
                  isExpanded: isExpanded,
                  onToggle: () {
                    expandedId.value = isExpanded ? null : tx.id;
                  },
                ),
              );
            }),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: PrimaryBrand.s500,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _HomeBottomNav(
        selectedIndex: 0,
        onTap: (_) {},
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? PrimaryBrand.s500 : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class _HomeBottomNav extends StatelessWidget {
  const _HomeBottomNav({
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.home_rounded,
              label: 'Home',
              isActive: selectedIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavItem(
              icon: Icons.calculate_outlined,
              label: 'Calculator',
              isActive: selectedIndex == 1,
              onTap: () => onTap(1),
              route: AppRoutes.calculator,
            ),
            const SizedBox(width: 56),
            _NavItem(
              icon: Icons.alarm_outlined,
              label: 'Remainder',
              isActive: selectedIndex == 2,
              onTap: () => onTap(2),
            ),
            _NavItem(
              icon: Icons.settings_outlined,
              label: 'Settings',
              isActive: selectedIndex == 3,
              onTap: () => onTap(3),
              route: AppRoutes.settings,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.route,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final String? route;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? PrimaryBrand.s500 : PrimaryText.s200;

    return GestureDetector(
      onTap: route != null ? () => context.push(route!) : onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 3),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
