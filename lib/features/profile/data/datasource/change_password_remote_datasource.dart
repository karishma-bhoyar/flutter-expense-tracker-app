import 'package:dio/dio.dart';
import 'package:flutter_expense_tracker_app/core/constants/api_constants.dart';
import 'package:flutter_expense_tracker_app/features/profile/data/models/change_password_request_model.dart';

class ChangePasswordRemoteDatasource {
  final Dio dio;

  ChangePasswordRemoteDatasource({required this.dio});
  Future<void> changePassword(ChangePasswordRequestModel request) async {
    await dio.put(ApiConstant.changePassword, data: request.toJson());
  }
}
