import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/error/error_handler.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/add_expense_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/delete_expense_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/expenses_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/get_expense_by_id_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/search_expenses_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/update_expense_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_state.dart';

class ExpenseCubit extends Cubit<ExpenseState> {
  final ExpensesUsecase expensesUsecase;
  final AddExpenseUsecase addExpenseUsecase;
  final GetExpenseByIdUsecase getExpenseByIdUsecase;
  final UpdateExpenseUsecase updateExpenseUsecase;
  final DeleteExpenseUsecase deleteExpenseUsecase;
  final SearchExpensesUsecase searchExpensesUsecase;

  ExpenseCubit({
    required this.expensesUsecase,
    required this.addExpenseUsecase,
    required this.getExpenseByIdUsecase,
    required this.updateExpenseUsecase,
    required this.deleteExpenseUsecase,
    required this.searchExpensesUsecase,
  }) : super(ExpenseInitial());

  Future<void> getExpenses() async {
    try {
      emit(const ExpenseLoading());
      final expense = await expensesUsecase();
      emit(ExpenseSuccess(expenses: expense));
    } catch (e) {
      emit(ExpenseFailure(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    required String description,
    required bool show,
  }) async {
    try {
      emit(const ExpenseLoading());
      await addExpenseUsecase(
        title: title,
        amount: amount,
        description: description,
        show: show,
      );
      emit(ExpenseAddSuccess());
      await getExpenses();
    } catch (e) {
      emit(ExpenseFailure(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> getExpenseById(int id) async {
    try {
      emit(const ExpenseLoading());
      final expense = await getExpenseByIdUsecase(id);
      emit(ExpenseDetailSuccess(expense: expense));
    } catch (e) {
      emit(ExpenseFailure(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> updateExpense({
    required int id,
    required String title,
    required double amount,
    required String description,
    required bool show,
  }) async {
    try {
      emit(const ExpenseLoading());
      await updateExpenseUsecase(
        id: id,
        title: title,
        amount: amount,
        description: description,
        show: show,
      );
      emit(ExpenseUpdateSuccess());
      // Fetch latest expenses after update
      await getExpenses();
    } catch (e) {
      emit(ExpenseFailure(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> deleteExpense(int id) async {
    try {
      emit(const ExpenseLoading());
      await deleteExpenseUsecase(id);
      emit(const ExpenseDeleteSuccess());
      // Fetch latest expenses after delete
      await getExpenses();
    } catch (e) {
      emit(ExpenseFailure(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> searchExpenses(String title) async {
    try {
      emit(const ExpenseLoading());
      final expenses = await searchExpensesUsecase(title);
      emit(ExpenseSuccess(expenses: expenses));
    } catch (e) {
      emit(ExpenseFailure(ErrorHandler.getErrorMessage(e)));
    }
  }
}
