import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';

class ExpensesUsecase {
  final ExpenseRepository repository;

  ExpensesUsecase({required this.repository});
  Future<List<ExpenseEntity>> call() async {
    return await repository.getExpenses();
  }
}
