import 'package:dio/dio.dart';
import 'package:flutter_expense_tracker_app/core/constants/api_constants.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_response_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/register_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/register_response_model.dart';

class AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDatasource({required this.dio});
  // register api
  Future<RegisterResponseModel> register(RegisterRequestModel request) async {
    final response = await dio.post(
      ApiConstant.register,
      data: request.toJson(),
    );
    final userJson = response.data["data"]["users"] as Map<String, dynamic>;
    return RegisterResponseModel.fromJson(userJson);
  }

  // login api
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final response = await dio.post(ApiConstant.login, data: request.toJson());
    return LoginResponseModel.fromJson(response.data);
  }
}
