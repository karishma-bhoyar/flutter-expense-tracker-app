import 'package:json_annotation/json_annotation.dart';

part 'add_expenses_request_model.g.dart';

@JsonSerializable()
class AddExpensesRequestModel {
  final String title;
  final double amount;
  final String description;
  final bool show;

  AddExpensesRequestModel({
    required this.title,
    required this.amount,
    required this.description,
    required this.show,
  });
  factory AddExpensesRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddExpensesRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddExpensesRequestModelToJson(this);
}
