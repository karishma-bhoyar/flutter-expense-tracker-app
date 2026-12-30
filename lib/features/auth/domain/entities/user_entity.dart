class UserEntity {
  final int id;
  final String username;
  final String email;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.createdAt,
  });
}
