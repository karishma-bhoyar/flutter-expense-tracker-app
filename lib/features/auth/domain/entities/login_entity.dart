import 'package:flutter_expense_tracker_app/features/auth/domain/entities/user_entity.dart';

class LoginEntity {
  final String accessToken;
  final UserEntity userentity;

  LoginEntity({required this.accessToken, required this.userentity});
}
