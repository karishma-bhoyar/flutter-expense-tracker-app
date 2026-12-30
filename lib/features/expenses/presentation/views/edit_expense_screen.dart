import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_cubit.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_state.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/widgets/expense_form_fields.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_back_app_bar.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/common_button.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/delete_confirmation_dialog.dart';

@RoutePage()
class EditExpenseScreen extends StatefulWidget {
  final ExpenseEntity expense;

  const EditExpenseScreen({super.key, required this.expense});

  @override
  State<EditExpenseScreen> createState() => _EditExpenseScreenState();
}

class _EditExpenseScreenState extends State<EditExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    titleController.text = widget.expense.title;
    descriptionController.text = widget.expense.description;
    final amount = widget.expense.amount;
    amountController.text = amount == amount.roundToDouble()
        ? amount.toInt().toString()
        : amount.toString();
  }

  Future<void> _confirmDelete() async {
    final confirm = await DeleteConfirmationDialog.show(context);
    if (confirm && mounted) {
      context.read<ExpenseCubit>().deleteExpense(widget.expense.id);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBackAppBar(title: 'Edit Expense'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExpenseFormFields(
                  titleController: titleController,
                  amountController: amountController,
                  descriptionController: descriptionController,
                ),
                const SizedBox(height: 28),
                BlocConsumer<ExpenseCubit, ExpenseState>(
                  listener: (context, state) {
                    if (state is ExpenseUpdateSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Expense updated successfully!'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                      context.router.pop(true);
                    }
                    if (state is ExpenseDeleteSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Expense deleted successfully!'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                      context.router.pop(true);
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
                    final isLoading = state is ExpenseLoading;
                    return Column(
                      children: [
                        CommonButton(
                          title: 'Update Expense',
                          isLoading: isLoading,
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    final sanitizedAmount = amountController
                                        .text
                                        .replaceAll(',', '')
                                        .trim();
                                    context.read<ExpenseCubit>().updateExpense(
                                      id: widget.expense.id,
                                      title: titleController.text.trim(),
                                      amount: double.parse(sanitizedAmount),
                                      description: descriptionController.text
                                          .trim(),
                                      show: widget.expense.show,
                                    );
                                  }
                                },
                        ),
                        const SizedBox(height: 12),
                        CommonButton(
                          title: 'Delete Expense',
                          icon: Icons.delete_outline_rounded,
                          isOutlined: true,
                          isDanger: true,
                          onPressed: isLoading ? null : _confirmDelete,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
