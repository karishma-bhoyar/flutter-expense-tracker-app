import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/app/routes/app_router.dart';
import 'package:flutter_expense_tracker_app/core/language/language_cubit.dart';
import 'package:flutter_expense_tracker_app/core/language/translations/app_localizations.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/core/theme/theme_cubit.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_back_app_bar.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_option_card.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/delete_confirmation_dialog.dart';

@RoutePage()
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;

  void _showLanguageDialog(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return BlocBuilder<LanguageCubit, String>(
          bloc: languageCubit,
          builder: (context, selectedLanguage) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              title: const Text('Select Language'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _languageTile(
                    title: 'English',
                    value: 'en',
                    groupvalue: selectedLanguage,
                    onChanged: (value) {
                      languageCubit.changeLanguage(value);
                      Navigator.pop(dialogContext);
                    },
                  ),
                  _languageTile(
                    title: 'हिन्दी',
                    value: 'hi',
                    groupvalue: selectedLanguage,
                    onChanged: (value) {
                      languageCubit.changeLanguage(value);
                      Navigator.pop(dialogContext);
                    },
                  ),
                  _languageTile(
                    title: 'मराठी',
                    value: 'mr',
                    groupvalue: selectedLanguage,
                    onChanged: (value) {
                      languageCubit.changeLanguage(value);
                      Navigator.pop(dialogContext);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showClearDataDialog(BuildContext context) async {
    final confirm = await DeleteConfirmationDialog.show(
      context,
      title: 'Clear App Data',
      message:
          'Are you sure you want to clear all app data? '
          'You will be logged out and your theme will reset to Light Mode. '
          'Your account and expenses stored on the server will remain safe.',
      cancelText: 'Cancel',
      confirmText: 'Clear Data',
    );

    if (!confirm || !context.mounted) return;

    try {
      await context.read<LoginCubit>().logout();

      if (!context.mounted) return;

      await context.read<ThemeCubit>().resetTheme();

      if (!context.mounted) return;

      context.router.replaceAll([const LoginRoute()]);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to clear app data. Please try again.'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBackAppBar(title: l10n.settings),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              AppOptionCard(
                margin: const EdgeInsets.only(bottom: 12),
                child: _SwitchSettingTile(
                  icon: Icons.notifications_none_rounded,
                  title: l10n.notifications,
                  value: notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      notificationsEnabled = value;
                    });
                  },
                ),
              ),
              BlocBuilder<ThemeCubit, bool>(
                builder: (context, isDarkMode) {
                  return AppOptionCard(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: _SwitchSettingTile(
                      icon: Icons.dark_mode_outlined,
                      title: l10n.darkMode,
                      value: isDarkMode,
                      onChanged: (value) {
                        context.read<ThemeCubit>().toggleTheme(value);
                      },
                    ),
                  );
                },
              ),
              BlocBuilder<LanguageCubit, String>(
                builder: (context, languageCode) {
                  final languageName = switch (languageCode) {
                    'hi' => 'हिन्दी',
                    'mr' => 'मराठी',
                    _ => 'English',
                  };

                  return AppOptionCard(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: AppOptionTile(
                      icon: Icons.language_rounded,
                      title: l10n.language,
                      subtitle: languageName,
                      onTap: () => _showLanguageDialog(context),
                    ),
                  );
                },
              ),
              AppOptionCard(
                child: AppOptionTile(
                  icon: Icons.delete_outline_rounded,
                  title: l10n.clearAppData,
                  onTap: () => _showClearDataDialog(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _languageTile({
    required String title,
    required String value,
    required String groupvalue,
    required ValueChanged<String> onChanged,
  }) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      // ignore: deprecated_member_use
      groupValue: groupvalue,
      activeColor: AppColors.primary,
      contentPadding: EdgeInsets.zero,
      // ignore: deprecated_member_use
      onChanged: (String? value) {
        if (value != null) {
          onChanged(value);
        }
      },
    );
  }
}

class _SwitchSettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchSettingTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 22,
            color: isDark ? Colors.grey.shade300 : const Color(0xFF3E3D4E),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.style(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isDark ? AppColors.white : AppColors.textPrimary,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.white,
            activeTrackColor: AppColors.primary,
            inactiveThumbColor: AppColors.white,
            inactiveTrackColor: isDark
                ? AppColors.darkBorder
                : const Color(0xFFD9D8E3),
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ],
      ),
    );
  }
}
