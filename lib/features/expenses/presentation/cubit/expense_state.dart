import 'package:equatable/equatable.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';

abstract class ExpenseState extends Equatable {
  const ExpenseState();
  @override
  List<Object?> get props => [];
}

class ExpenseInitial extends ExpenseState {
  const ExpenseInitial();
}

class ExpenseLoading extends ExpenseState {
  const ExpenseLoading();
}

class ExpenseSuccess extends ExpenseState {
  final List<ExpenseEntity> expenses;

  const ExpenseSuccess({required this.expenses});
  @override
  List<Object?> get props => [expenses];
}

class ExpenseFailure extends ExpenseState {
  final String message;

  const ExpenseFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class ExpenseAddSuccess extends ExpenseState {
  const ExpenseAddSuccess();
}

class ExpenseUpdateSuccess extends ExpenseState {
  const ExpenseUpdateSuccess();
}

class ExpenseDeleteSuccess extends ExpenseState {
  const ExpenseDeleteSuccess();
}

class ExpenseDetailSuccess extends ExpenseState {
  final ExpenseEntity expense;

  const ExpenseDetailSuccess({required this.expense});
  @override
  List<Object?> get props => [expense];
}
