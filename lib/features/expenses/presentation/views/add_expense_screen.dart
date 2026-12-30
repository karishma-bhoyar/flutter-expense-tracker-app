import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_cubit.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_state.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/widgets/expense_form_fields.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_back_app_bar.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/common_button.dart';

@RoutePage()
class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBackAppBar(title: 'Add Expense'),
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
                    if (state is ExpenseAddSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Expense added successfully!'),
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
                    return CommonButton(
                      title: 'Save Expense',
                      isLoading: state is ExpenseLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final sanitizedAmount = amountController.text
                              .replaceAll(',', '')
                              .trim();
                          context.read<ExpenseCubit>().addExpense(
                            title: titleController.text.trim(),
                            amount: double.parse(sanitizedAmount),
                            description: descriptionController.text.trim(),
                            show: true,
                          );
                        }
                      },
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
