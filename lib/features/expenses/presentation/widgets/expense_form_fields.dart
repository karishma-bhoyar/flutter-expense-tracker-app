import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/common_text_field.dart';

class ExpenseFormFields extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController amountController;
  final TextEditingController descriptionController;

  const ExpenseFormFields({
    super.key,
    required this.titleController,
    required this.amountController,
    required this.descriptionController,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor = isDark ? AppColors.white : AppColors.textPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Title',
          style: AppTextStyles.label.copyWith(color: labelColor),
        ),
        const SizedBox(height: 8),
        CommonTextField(
          controller: titleController,
          hintText: 'e.g. Food, Shopping',
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter expense title';
            }
            return null;
          },
        ),
        const SizedBox(height: 18),
        Text(
          'Amount',
          style: AppTextStyles.label.copyWith(color: labelColor),
        ),
        const SizedBox(height: 8),
        CommonTextField(
          controller: amountController,
          hintText: '0.00',
          prefixWidget: Padding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            child: Text(
              '₹',
              style: AppTextStyles.style(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey.shade300 : AppColors.textPrimary,
              ),
            ),
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: (value) {
            final sanitized = (value ?? '').replaceAll(',', '').trim();
            final amount = double.tryParse(sanitized);
            if (amount == null || amount <= 0) {
              return 'Please enter a valid amount';
            }
            return null;
          },
        ),
        const SizedBox(height: 18),
        Text(
          'Description (Optional)',
          style: AppTextStyles.label.copyWith(color: labelColor),
        ),
        const SizedBox(height: 8),
        CommonTextField(
          controller: descriptionController,
          hintText: 'Add a note...',
          maxLines: 4,
        ),
      ],
    );
  }
}
