class ChangePasswordEntity {
  final String currentPassword;
  final String newPassword;

  const ChangePasswordEntity({
    required this.currentPassword,
    required this.newPassword,
  });
}
