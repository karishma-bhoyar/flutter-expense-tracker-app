import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';

class DashboardHeader extends StatelessWidget {
  final VoidCallback? onAvatarTap;

  const DashboardHeader({super.key, this.onAvatarTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Expense Tracker',
          style: AppTextStyles.title.copyWith(
            fontSize: 21,
            color: isDark ? AppColors.white : AppColors.textPrimary,
          ),
        ),
        GestureDetector(
          onTap: onAvatarTap,
          child: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primary.withValues(alpha: 0.22)
                  : AppColors.avatarBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.primary,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }
}
