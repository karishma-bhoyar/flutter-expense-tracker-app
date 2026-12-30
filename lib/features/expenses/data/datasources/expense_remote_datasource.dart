import 'package:dio/dio.dart';
import 'package:flutter_expense_tracker_app/core/constants/api_constants.dart';
import 'package:flutter_expense_tracker_app/features/expenses/data/models/add_expenses_request_model.dart';
import 'package:flutter_expense_tracker_app/features/expenses/data/models/expense_model.dart';

class ExpenseRemoteDatasource {
  final Dio dio;

  ExpenseRemoteDatasource({required this.dio});

  Future<List<ExpenseModel>> getAllExpenses() async {
    final response = await dio.get(ApiConstant.expenses);
    final List<dynamic> expenses = response.data['data']['expenses'];
    return expenses.map((expense) => ExpenseModel.fromJson(expense)).toList();
  }

  // Add expense
  Future<ExpenseModel> addExpense(AddExpensesRequestModel request) async {
    final response = await dio.post(
      ApiConstant.expenses,
      data: request.toJson(),
    );

    return ExpenseModel.fromJson(response.data['data']['expense']);
  }

  // Get expense by ID
  Future<ExpenseModel> getExpenseById(int id) async {
    final response = await dio.get("${ApiConstant.expenses}$id");
    return ExpenseModel.fromJson(response.data['data']['expenses']);
  }

  // Update expense
  Future<ExpenseModel> updateExpense(
    int id,
    AddExpensesRequestModel request,
  ) async {
    final response = await dio.put(
      "${ApiConstant.expenses}$id",
      data: request.toJson(),
    );
    return ExpenseModel.fromJson(response.data["data"]['expenses']);
  }

  //delete expense
  Future<void> deleteExpense(int id) async {
    await dio.delete('${ApiConstant.expenses}$id');
  }

  //SearchExpenses
  Future<List<ExpenseModel>> searchExpenses(String title) async {
    final response = await dio.get(
      '${ApiConstant.expenses}search/',
      queryParameters: {'title': title},
    );
    final List<dynamic> expenses = response.data['data']['expenses'];
    return expenses.map((expense) => ExpenseModel.fromJson(expense)).toList();
  }
}
