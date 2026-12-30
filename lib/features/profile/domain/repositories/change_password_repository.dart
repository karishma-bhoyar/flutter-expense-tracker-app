import 'package:flutter_expense_tracker_app/features/profile/domain/entity/change_password_entity.dart';

abstract class ChangePasswordRepository {
  Future<void> changePassword(ChangePasswordEntity request);
}
