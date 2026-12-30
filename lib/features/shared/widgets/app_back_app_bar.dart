import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';

class AppBackAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onBack;

  const AppBackAppBar({super.key, this.title, this.onBack});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? AppColors.white : AppColors.textPrimary;

    return AppBar(
      backgroundColor: isDark ? AppColors.darkScaffold : AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: IconButton(
        onPressed: onBack ?? () => context.router.pop(),
        icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: foreground),
      ),
      title: title != null
          ? Text(
              title!,
              style: AppTextStyles.title.copyWith(color: foreground, fontSize: 19),
            )
          : null,
    );
  }
}
