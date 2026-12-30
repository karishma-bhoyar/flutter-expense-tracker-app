// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_expenses_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddExpensesRequestModel _$AddExpensesRequestModelFromJson(
  Map<String, dynamic> json,
) => AddExpensesRequestModel(
  title: json['title'] as String,
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String,
  show: json['show'] as bool,
);

Map<String, dynamic> _$AddExpensesRequestModelToJson(
  AddExpensesRequestModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'amount': instance.amount,
  'description': instance.description,
  'show': instance.show,
};
