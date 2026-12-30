import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? prefixIcon;
  final Widget? prefixWidget;
  final Widget? suffixIcon;
  final bool obsecureText;
  final String? Function(String?)? validator;
  final bool readOnly;
  final int maxLines;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final Color? fillColor;
  final double borderRadius;
  final bool showBorder;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIcon,
    this.prefixWidget,
    this.suffixIcon,
    this.validator,
    this.obsecureText = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.fillColor,
    this.borderRadius = 12,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultFill = isDark ? AppColors.darkInput : AppColors.inputBackground;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.border;

    final Widget? resolvedPrefix = prefixWidget ??
        (prefixIcon != null
            ? Icon(
                prefixIcon,
                size: 20,
                color: isDark ? Colors.grey.shade400 : AppColors.textSecondary,
              )
            : null);

    return TextFormField(
      onChanged: onChanged,
      controller: controller,
      obscureText: obsecureText,
      keyboardType: keyboardType,
      readOnly: readOnly,
      maxLines: obsecureText ? 1 : maxLines,
      validator: validator,
      style: AppTextStyles.style(
        fontSize: 15,
        color: isDark ? AppColors.white : AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: fillColor ?? defaultFill,
        prefixIcon: resolvedPrefix,
        suffixIcon: suffixIcon,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: maxLines > 1 ? 14 : 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: showBorder
              ? BorderSide(color: borderColor)
              : BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: showBorder
              ? BorderSide(color: borderColor)
              : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}
