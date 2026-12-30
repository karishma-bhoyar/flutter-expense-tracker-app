import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/app/routes/app_router.dart';
import 'package:flutter_expense_tracker_app/core/di/injection.dart';
import 'package:flutter_expense_tracker_app/core/language/app_language.dart';
import 'package:flutter_expense_tracker_app/core/storage/token_storage.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_option_card.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/delete_confirmation_dialog.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? username;
  String? email;
  int? userId;
  DateTime? createdAt;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserDetails();
  }

  Future<void> _loadUserDetails() async {
    final storage = sl<TokenStorage>();

    final savedUsername = await storage.getUsername();
    final savedEmail = await storage.getEmail();
    final savedUserId = await storage.getUserId();
    final savedCreatedAt = await storage.getCreatedAt();

    if (!mounted) return;

    setState(() {
      username = savedUsername;
      email = savedEmail;
      userId = savedUserId;
      createdAt = savedCreatedAt;
      isLoading = false;
    });
  }

  Future<void> _showLogoutDialog(BuildContext context) async {
    final l10n = AppLanguage.of(context);

    final confirm = await DeleteConfirmationDialog.show(
      context,
      title: l10n.logout,
      message: 'Are you sure you want to logout?',
      cancelText: l10n.cancel,
      confirmText: l10n.logout,
      icon: Icons.logout_rounded,
    );

    if (confirm && context.mounted) {
      await context.read<LoginCubit>().logout();

      if (context.mounted) {
        context.router.replaceAll([const LoginRoute()]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLanguage.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? AppColors.white : AppColors.textPrimary;
    final subtitleColor = isDark
        ? Colors.grey.shade400
        : AppColors.textSecondary;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          l10n.profile,
          style: AppTextStyles.title.copyWith(fontSize: 22, color: titleColor),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: isDark
                        ? AppColors.primary.withValues(alpha: 0.22)
                        : AppColors.avatarBackground,
                    child: const Icon(
                      Icons.person_rounded,
                      size: 46,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    username ?? 'User Name',
                    style: AppTextStyles.style(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email ?? 'Email unavailable',
                    style: AppTextStyles.style(
                      fontSize: 13.5,
                      color: subtitleColor,
                    ),
                  ),
                  const SizedBox(height: 26),
                  AppGroupedOptionCard(
                    children: [
                      AppOptionTile(
                        icon: Icons.person_outline_rounded,
                        title: l10n.personalInformation,
                        onTap: () {
                          context.router.push(
                            PersonalInformationRoute(
                              username: username ?? 'User Name',
                              email: email ?? 'Email unavailable',
                              userId: userId ?? 0,
                              createdAt: createdAt ?? DateTime.now(),
                            ),
                          );
                        },
                      ),
                      AppOptionTile(
                        icon: Icons.settings_outlined,
                        title: l10n.settings,
                        onTap: () {
                          context.router.push(const SettingsRoute());
                        },
                      ),
                      AppOptionTile(
                        icon: Icons.lock_outline_rounded,
                        title: l10n.changePassword,
                        onTap: () {
                          context.router.push(const ChangePasswordRoute());
                        },
                      ),
                      AppOptionTile(
                        icon: Icons.info_outline_rounded,
                        title: l10n.aboutApp,
                        onTap: () {
                          context.router.push(const AboutAppRoute());
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppOptionCard(
                    child: AppOptionTile(
                      icon: Icons.logout_rounded,
                      title: l10n.logout,
                      isDanger: true,
                      onTap: () => _showLogoutDialog(context),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
