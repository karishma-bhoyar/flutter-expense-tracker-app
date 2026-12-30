import 'package:flutter_expense_tracker_app/features/expenses/data/datasources/expense_remote_datasource.dart';
import 'package:flutter_expense_tracker_app/features/expenses/data/models/add_expenses_request_model.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';

class ExpenseRepoImpl implements ExpenseRepository {
  final ExpenseRemoteDatasource remoteDatasource;

  ExpenseRepoImpl({required this.remoteDatasource});
  @override
  Future<ExpenseEntity> addExpense({
    required String title,
    required double amount,
    required String description,
    required bool show,
  }) async {
    final request = AddExpensesRequestModel(
      title: title,
      amount: amount,
      description: description,
      show: show,
    );
    return await remoteDatasource.addExpense(request);
  }

  @override
  Future<void> deleteExpense(int id) async {
    await remoteDatasource.deleteExpense(id);
  }

  @override
  Future<ExpenseEntity> getExpenseById(int id) async {
    return await remoteDatasource.getExpenseById(id);
  }

  @override
  Future<List<ExpenseEntity>> getExpenses() async {
    return await remoteDatasource.getAllExpenses();
  }

  @override
  Future<List<ExpenseEntity>> searchExpenses(String title) async {
    return await remoteDatasource.searchExpenses(title);
  }

  @override
  Future<ExpenseEntity> updateExpense({
    required int id,
    required String title,
    required double amount,
    required String description,
    required bool show,
  }) async {
    final request = AddExpensesRequestModel(
      title: title,
      amount: amount,
      description: description,
      show: show,
    );
    return await remoteDatasource.updateExpense(id, request);
  }
}
