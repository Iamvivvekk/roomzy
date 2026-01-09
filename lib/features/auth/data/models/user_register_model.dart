// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:roomzy/core/utils/timestamp_converter.dart';

part 'user_register_model.g.dart';

@JsonSerializable()
class UserRegisterModel {
  final String email;
  @JsonKey(includeToJson: false)
  final String password;
  final String firstName;
  final String lastName;
  final String phone;
  final String fcmToken;
  @TimestampConverter()
  final DateTime createdAt;
  @TimestampConverter()
  final DateTime updatedAt;

  UserRegisterModel({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserRegisterModel.fromJson(Map<String, dynamic> json) =>
      _$UserRegisterModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserRegisterModelToJson(this);
}
