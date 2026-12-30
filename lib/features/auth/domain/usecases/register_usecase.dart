import 'package:flutter_expense_tracker_app/features/auth/data/models/register_request_model.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase({required this.repository});

  Future<UserEntity> call(RegisterRequestModel request) async {
    return await repository.register(request);
  }
}
