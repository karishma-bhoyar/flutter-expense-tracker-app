import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'expense_model.g.dart';

@JsonSerializable()
class ExpenseModel extends ExpenseEntity {
  @JsonKey(name: 'created_at')
  @override
  final DateTime createdAt;

  const ExpenseModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.description,
    required this.createdAt,
    required super.show,
  }) : super(createdAt: createdAt);

  factory ExpenseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseModelToJson(this);
}
