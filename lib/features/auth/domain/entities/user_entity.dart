// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:roomzy/core/utils/timestamp_converter.dart';

class UserEntity extends Equatable {
  @JsonKey(name: 'uid')
  final String id;
  final String email;
  final String phone;
  final String firstName;
  final String lastName;
  final String? gender;
  @TimestampConverter()
  final DateTime createdAt;
  @TimestampConverter()
  final DateTime updatedAt;
  final String? fcmToken;
  final String role;
  const UserEntity({
    required this.id,
    required this.email,
    this.phone = "",
    this.fcmToken = "",
    this.role = "user",
    required this.firstName,
    this.gender,
    required this.lastName,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props {
    return [
      id,
      email,
      phone,
      firstName,
      lastName,
      createdAt,
      updatedAt,
      fcmToken,
    ];
  }
}
