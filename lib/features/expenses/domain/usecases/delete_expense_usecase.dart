import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';

class DeleteExpenseUsecase {
  final ExpenseRepository repository;

  DeleteExpenseUsecase({required this.repository});
  Future<void> call(int id) async {
    await repository.deleteExpense(id);
  }
}
