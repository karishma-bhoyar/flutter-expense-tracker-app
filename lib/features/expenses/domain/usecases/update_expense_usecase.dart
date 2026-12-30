import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';

class UpdateExpenseUsecase {
  final ExpenseRepository repository;

  UpdateExpenseUsecase({required this.repository});
  Future<ExpenseEntity> call({
    required int id,
    required String title,
    required double amount,
    required String description,
    required bool show,
  }) async {
    return await repository.updateExpense(
      id: id,
      title: title,
      amount: amount,
      description: description,
      show: show,
    );
  }
}
