import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';

class SearchExpensesUsecase {
  final ExpenseRepository repository;

  SearchExpensesUsecase({required this.repository});
  Future<List<ExpenseEntity>> call(String title) async {
    return await repository.searchExpenses(title);
  }
}
