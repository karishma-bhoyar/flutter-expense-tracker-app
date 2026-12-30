import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/entities/login_entity.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase({required this.repository});
  Future<LoginEntity> call(LoginRequestModel request) async {
    return await repository.login(request);
  }
}
