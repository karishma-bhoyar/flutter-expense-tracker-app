import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/app/routes/app_router.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/core/utils/app_formatters.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_cubit.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_state.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/widgets/expense_item_widget.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/delete_confirmation_dialog.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/no_data_found_widget.dart';

class RecentExpensesSection extends StatelessWidget {
  final VoidCallback? onSeeAllTap;

  const RecentExpensesSection({super.key, this.onSeeAllTap});

  Future<void> _confirmDelete(BuildContext context, int id) async {
    final confirm = await DeleteConfirmationDialog.show(context);

    if (confirm && context.mounted) {
      context.read<ExpenseCubit>().deleteExpense(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Expenses',
              style: AppTextStyles.sectionTitle.copyWith(
                color: isDark ? AppColors.white : AppColors.textPrimary,
              ),
            ),
            TextButton(
              onPressed:
                  onSeeAllTap ??
                  () {
                    context.router.push(ExpensesRoute());
                  },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'See All',
                style: AppTextStyles.style(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        BlocBuilder<ExpenseCubit, ExpenseState>(
          builder: (context, state) {
            if (state is ExpenseLoading) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (state is ExpenseFailure) {
              return NoDataFoundWidget(
                icon: Icons.cloud_off_rounded,
                iconColor: AppColors.error,
                iconBackgroundColor: AppColors.errorLight,
                title: 'Unable to Load Expenses',
                subtitle: state.message,
                actionLabel: 'Retry',
                onAction: () => context.read<ExpenseCubit>().getExpenses(),
              );
            }

            if (state is ExpenseSuccess) {
              if (state.expenses.isEmpty) {
                return const NoDataFoundWidget(
                  title: 'No Recent Expenses',
                  subtitle: 'Tap + to add your first expense.',
                );
              }

              final recentExpenses = [...state.expenses]
                ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

              final expenses = recentExpenses.take(3).toList();

              return Column(
                children: expenses.map((expense) {
                  return ExpenseItemWidget(
                    title: expense.title,
                    date: AppFormatters.formatDate(expense.createdAt),
                    amount: AppFormatters.formatExpenseCurrency(expense.amount),
                    showMenu: false,
                    onEdit: () async {
                      final result = await context.router.push<bool>(
                        EditExpenseRoute(expense: expense),
                      );

                      if (result == true && context.mounted) {
                        context.read<ExpenseCubit>().getExpenses();
                      }
                    },
                    onDelete: () {
                      _confirmDelete(context, expense.id);
                    },
                  );
                }).toList(),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
