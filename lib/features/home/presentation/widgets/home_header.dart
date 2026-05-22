import 'package:flutter/material.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.userName,
    required this.avatarUrl,
    required this.onSearchTap,
    required this.onMoreTap,
    super.key,
  });

  final String userName;
  final String? avatarUrl;
  final VoidCallback onSearchTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundImage:
              avatarUrl != null ? NetworkImage(avatarUrl!) : null,
          backgroundColor: PrimaryBrand.s100,
          child: avatarUrl == null
              ? Text(
                  userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: PrimaryBrand.s600,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Hello,',
              style: AppTextStyles.bodyMedium.copyWith(
                color: PrimaryText.s200,
                height: 1.1,
              ),
            ),
            Text(
              userName,
              style: AppTextStyles.titleLarge.copyWith(
                color: PrimaryText.s500,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ],
        ),
        const Spacer(),
        _CircleIconButton(icon: Icons.search, onTap: onSearchTap),
        const SizedBox(width: 8),
        _CircleIconButton(icon: Icons.more_vert, onTap: onMoreTap),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Color(0xFFEEEEF4),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: PrimaryText.s500),
      ),
    );
  }
}
