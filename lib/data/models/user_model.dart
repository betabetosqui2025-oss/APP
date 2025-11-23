import 'package:application_lfarma/domain/entities/user.dart';

class UserModel {
  final String token;
  final String username;
  final String role;
  final String message;
  final String type;

  UserModel({
    required this.token,
    required this.username,
    required this.role,
    required this.message,
    required this.type,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'] ?? '',
      username: json['username'] ?? '',
      role: json['role'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? 'Bearer',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'username': username,
      'role': role,
      'message': message,
      'type': type,
    };
  }

  User toEntity() {
    return User(
      token: token,
      username: username,
      role: role,
    );
  }
}