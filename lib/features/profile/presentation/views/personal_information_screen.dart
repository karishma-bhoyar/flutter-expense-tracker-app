import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/language/app_language.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/core/utils/app_formatters.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_back_app_bar.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_option_card.dart';

@RoutePage()
class PersonalInformationScreen extends StatelessWidget {
  final String username;
  final String email;
  final int userId;
  final DateTime createdAt;

  const PersonalInformationScreen({
    super.key,
    required this.username,
    required this.email,
    required this.userId,
    required this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLanguage.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBackAppBar(title: l10n.personalInformation),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 10),
              CircleAvatar(
                radius: 48,
                backgroundColor: isDark
                    ? AppColors.primary.withValues(alpha: 0.22)
                    : AppColors.avatarBackground,
                child: const Icon(
                  Icons.person_rounded,
                  size: 50,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 26),
              _InformationRowCard(
                icon: Icons.person_outline_rounded,
                label: l10n.username,
                value: username,
              ),
              _InformationRowCard(
                icon: Icons.mail_outline_rounded,
                label: l10n.email,
                value: email,
              ),
              _InformationRowCard(
                icon: Icons.badge_outlined,
                label: l10n.userId,
                value: userId.toString(),
              ),
              _InformationRowCard(
                icon: Icons.calendar_today_outlined,
                label: l10n.accountCreated,
                value: AppFormatters.formatDate(createdAt),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InformationRowCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InformationRowCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppOptionCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isDark ? Colors.grey.shade300 : AppColors.textSecondary,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.style(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDark
                          ? Colors.grey.shade400
                          : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    value,
                    style: AppTextStyles.style(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.white : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
