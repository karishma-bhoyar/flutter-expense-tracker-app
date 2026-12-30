import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';

abstract class ExpenseRepository {
  Future<List<ExpenseEntity>> getExpenses();

  Future<ExpenseEntity> addExpense({
    required String title,
    required double amount,
    required String description,
    required bool show,
  });

  Future<ExpenseEntity> getExpenseById(int id);

  Future<ExpenseEntity> updateExpense({
    required int id,
    required String title,
    required double amount,
    required String description,
    required bool show,
  });

  Future<void> deleteExpense(int id);

  Future<List<ExpenseEntity>> searchExpenses(String title);
}
