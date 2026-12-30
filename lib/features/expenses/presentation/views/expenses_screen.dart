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
import 'package:flutter_expense_tracker_app/features/shared/widgets/common_text_field.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/delete_confirmation_dialog.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/no_data_found_widget.dart';

@RoutePage()
class ExpensesScreen extends StatefulWidget {
  final bool showFab;

  const ExpensesScreen({super.key, this.showFab = true});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final TextEditingController searchController = TextEditingController();

  Future<void> _confirmDelete(int id) async {
    final confirm = await DeleteConfirmationDialog.show(context);

    if (confirm && mounted) {
      context.read<ExpenseCubit>().deleteExpense(id);
    }
  }

  void _searchExpenses(String value) {
    if (value.trim().isEmpty) {
      context.read<ExpenseCubit>().getExpenses();
    } else {
      context.read<ExpenseCubit>().searchExpenses(value.trim());
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpenseCubit>().getExpenses();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final canPop = context.router.canPop();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        leading: canPop
            ? IconButton(
                onPressed: () => context.router.pop(),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 20,
                  color: isDark ? AppColors.white : AppColors.textPrimary,
                ),
              )
            : null,
        title: Text(
          'Expenses',
          style: AppTextStyles.title.copyWith(
            fontSize: 22,
            color: isDark ? AppColors.white : AppColors.textPrimary,
          ),
        ),
      ),
      floatingActionButton: widget.showFab
          ? FloatingActionButton(
              onPressed: () async {
                final result = await context.router.push<bool>(
                  const AddExpenseRoute(),
                );
                if (result == true && context.mounted) {
                  context.read<ExpenseCubit>().getExpenses();
                }
              },
              shape: const CircleBorder(),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              elevation: 4,
              child: const Icon(Icons.add_rounded, size: 28),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
            child: CommonTextField(
              prefixIcon: Icons.search_rounded,
              controller: searchController,
              hintText: 'Search expenses...',
              fillColor: isDark
                  ? AppColors.darkInput
                  : AppColors.searchBackground,
              showBorder: false,
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        searchController.clear();
                        setState(() {});
                        context.read<ExpenseCubit>().getExpenses();
                      },
                      icon: const Icon(Icons.close_rounded, size: 20),
                    )
                  : null,
              onChanged: (value) {
                setState(() {});
                _searchExpenses(value);
              },
            ),
          ),
          Expanded(
            child: BlocConsumer<ExpenseCubit, ExpenseState>(
              listener: (context, state) {
                if (state is ExpenseDeleteSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Expense deleted successfully!'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                  context.read<ExpenseCubit>().getExpenses();
                }
                if (state is ExpenseFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is ExpenseLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ExpenseFailure) {
                  return NoDataFoundWidget(
                    icon: Icons.cloud_off_rounded,
                    iconColor: AppColors.error,
                    iconBackgroundColor: AppColors.errorLight,
                    title: 'Unable to Load Expenses',
                    subtitle: state.message,
                    actionLabel: 'Retry',
                    onAction: () => _searchExpenses(searchController.text),
                  );
                }
                if (state is ExpenseSuccess) {
                  if (state.expenses.isEmpty) {
                    final isSearching = searchController.text.trim().isNotEmpty;
                    return NoDataFoundWidget(
                      icon: isSearching
                          ? Icons.search_off_rounded
                          : Icons.receipt_long_outlined,
                      title: 'No Data Found',
                      subtitle: isSearching
                          ? 'No expenses match "${searchController.text.trim()}".'
                          : 'No expenses added yet. Tap + to add one.',
                    );
                  }
                  final expenses = [...state.expenses]
                    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 90),
                    itemCount: expenses.length,
                    itemBuilder: (context, index) {
                      final expense = expenses[index];
                      return ExpenseItemWidget(
                        onDelete: () {
                          _confirmDelete(expense.id);
                        },
                        onEdit: () async {
                          final result = await context.router.push<bool>(
                            EditExpenseRoute(expense: expense),
                          );

                          if (result == true && context.mounted) {
                            context.read<ExpenseCubit>().getExpenses();
                          }
                        },
                        title: expense.title,
                        date: AppFormatters.formatDate(expense.createdAt),
                        amount: AppFormatters.formatExpenseCurrency(
                          expense.amount,
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
