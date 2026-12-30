import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/register_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/entities/login_entity.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> register(RegisterRequestModel request);
  Future<LoginEntity> login(LoginRequestModel request);
}
