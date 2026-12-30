import 'package:flutter_expense_tracker_app/features/profile/data/datasource/change_password_remote_datasource.dart';
import 'package:flutter_expense_tracker_app/features/profile/data/models/change_password_request_model.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/entity/change_password_entity.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/repositories/change_password_repository.dart';

class ChangePasswordRepositoryImpl implements ChangePasswordRepository {
  final ChangePasswordRemoteDatasource remoteDatasource;

  ChangePasswordRepositoryImpl({required this.remoteDatasource});

  @override
  Future<void> changePassword(ChangePasswordEntity request) async {
    final requestModel = ChangePasswordRequestModel(
      currentPassword: request.currentPassword,
      newPassword: request.newPassword,
    );

    await remoteDatasource.changePassword(requestModel);
  }
}
