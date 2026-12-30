import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';

class GetExpenseByIdUsecase {
  final ExpenseRepository repository;

  GetExpenseByIdUsecase({required this.repository});
  Future<ExpenseEntity> call(int id) async {
    return await repository.getExpenseById(id);
  }
}
