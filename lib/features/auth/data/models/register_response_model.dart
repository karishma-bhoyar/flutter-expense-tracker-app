import 'package:json_annotation/json_annotation.dart';

part 'register_response_model.g.dart';

@JsonSerializable()
class RegisterResponseModel {
  final int id;
  final String username;
  final String email;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  RegisterResponseModel({
    required this.id,
    required this.username,
    required this.email,
    required this.createdAt,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterResponseModelToJson(this);
}
