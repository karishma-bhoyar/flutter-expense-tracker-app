import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/error/error_handler.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/entity/change_password_entity.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/cubit/change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ChangePasswordUsecase changePasswordUsecase;
  ChangePasswordCubit({required this.changePasswordUsecase})
    : super(ChangePasswordInitial());

  Future<void> changePassword(ChangePasswordEntity request) async {
    try {
      emit(ChangePasswordLoading());
      await changePasswordUsecase.call(request);
      emit(ChangePasswordSuccess());
    } catch (e) {
      emit(ChangePasswordFailure(ErrorHandler.getErrorMessage(e)));
    }
  }
}
