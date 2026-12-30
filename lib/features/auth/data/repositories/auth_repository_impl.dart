import 'package:flutter_expense_tracker_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_response_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/register_request_model.dart'
    show RegisterRequestModel;
import 'package:flutter_expense_tracker_app/features/auth/data/models/register_response_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/entities/login_entity.dart';

import 'package:flutter_expense_tracker_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl({required this.remoteDatasource});

  @override
  Future<UserEntity> register(RegisterRequestModel request) async {
    final RegisterResponseModel response = await remoteDatasource.register(
      request,
    );

    return UserEntity(
      id: response.id,
      username: response.username,
      email: response.email,
      createdAt: response.createdAt,
    );
  }

  @override
  Future<LoginEntity> login(LoginRequestModel request) async {
    final LoginResponseModel response = await remoteDatasource.login(request);
    return LoginEntity(
      accessToken: response.accessToken,
      userentity: UserEntity(
        id: response.user.id,
        username: response.user.username,
        email: response.user.email,
        createdAt: response.user.createdAt,
      ),
    );
  }
}
