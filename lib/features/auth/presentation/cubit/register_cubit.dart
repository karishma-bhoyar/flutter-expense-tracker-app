import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/error/error_handler.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/models/register_request_model.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;
  RegisterCubit({required this.registerUseCase}) : super(RegisterInitial());

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    emit(const RegisterLoading());
    try {
      final request = RegisterRequestModel(
        username: username,
        email: email,
        password: password,
      );
      final user = await registerUseCase(request);
      emit(RegisterSuccess(user: user));
    } catch (e) {
      emit(RegisterFailure(message: ErrorHandler.getErrorMessage(e)));
    }
  }
}
