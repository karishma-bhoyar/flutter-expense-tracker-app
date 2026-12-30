import 'package:flutter_expense_tracker_app/features/profile/domain/entity/change_password_entity.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/repositories/change_password_repository.dart';

class ChangePasswordUsecase {
  final ChangePasswordRepository repository;

  ChangePasswordUsecase({required this.repository});

  Future<void> call(ChangePasswordEntity request) async {
    await repository.changePassword(request);
  }
}
