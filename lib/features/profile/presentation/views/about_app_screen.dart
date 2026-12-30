import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/language/app_language.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_back_app_bar.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_option_card.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_wallet_logo.dart';

@RoutePage()
class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLanguage.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? AppColors.white : AppColors.textPrimary;
    final subtitleColor = isDark
        ? Colors.grey.shade400
        : AppColors.textSecondary;

    return Scaffold(
      appBar: AppBackAppBar(title: l10n.aboutApp),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 14),
              const AppWalletLogo(size: 62, showContainer: true),
              const SizedBox(height: 16),
              Text(
                'Expense Tracker',
                style: AppTextStyles.title.copyWith(
                  fontSize: 21,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.version,
                style: AppTextStyles.subtitle.copyWith(color: subtitleColor),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.aboutAppDescription,
                textAlign: TextAlign.center,
                style: AppTextStyles.style(
                  fontSize: 13.5,
                  color: subtitleColor,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              AppGroupedOptionCard(
                children: [
                  AppOptionTile(
                    icon: Icons.star_border_rounded,
                    title: l10n.rateApp,
                    onTap: () {},
                  ),
                  AppOptionTile(
                    icon: Icons.verified_user_outlined,
                    title: l10n.privacyPolicy,
                    onTap: () {},
                  ),
                  AppOptionTile(
                    icon: Icons.description_outlined,
                    title: l10n.termsAndConditions,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
