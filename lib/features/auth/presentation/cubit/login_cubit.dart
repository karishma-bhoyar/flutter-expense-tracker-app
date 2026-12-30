import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/error/error_handler.dart';
import 'package:flutter_expense_tracker_app/core/storage/token_storage.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/loginmodels/login_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase loginUsecase;
  final TokenStorage tokenStorage;

  LoginCubit({required this.loginUsecase, required this.tokenStorage})
    : super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    try {
      emit(LoginLoading());
      final request = LoginRequestModel(email: email, password: password);
      final result = await loginUsecase(request);
      await tokenStorage.saveToken(result.accessToken);
      await tokenStorage.saveUserDetails(
        username: result.userentity.username,
        email: result.userentity.email,
        userId: result.userentity.id,
        createdAt: result.userentity.createdAt,
      );
      emit(LoginSuccess(result));
    } catch (e) {
      emit(LoginFailure(ErrorHandler.getErrorMessage(e)));
    }
  }

  Future<void> logout() async {
    try {
      await tokenStorage.clearAppData();
      emit(LoginInitial());
    } catch (e) {
      emit(LoginFailure(ErrorHandler.getErrorMessage(e)));
      rethrow;
    }
  }
}
