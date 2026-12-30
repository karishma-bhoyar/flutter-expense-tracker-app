// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseModel _$ExpenseModelFromJson(Map<String, dynamic> json) => ExpenseModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  show: json['show'] as bool,
);

Map<String, dynamic> _$ExpenseModelToJson(ExpenseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'amount': instance.amount,
      'description': instance.description,
      'show': instance.show,
      'created_at': instance.createdAt.toIso8601String(),
    };
