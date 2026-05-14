import 'role_model.dart';
import 'class_model.dart';


class user_model {
  final int id;
  final String name;
  final String username;
  final role_model role;
  final class_model className;

  user_model({
    required this.id,
    required this.name,
    required this.username,
    required this.role,
    required this.className,
  });

  factory user_model.fromJson(Map<String, dynamic> json) {
    return user_model(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      role: role_model.fromJson(json['role']),
      className: class_model.fromJson(json['class']),
    );
  }
}