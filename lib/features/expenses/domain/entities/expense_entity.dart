import 'package:equatable/equatable.dart';

class ExpenseEntity extends Equatable {
  final int id;
  final String title;
  final double amount;
  final String description;
  final DateTime createdAt;
  final bool show;

  const ExpenseEntity({
    required this.id,
    required this.title,
    required this.amount,
    required this.description,
    required this.createdAt,
    required this.show,
  });

  @override
  List<Object?> get props => [id, title, amount, description, createdAt, show];
}
