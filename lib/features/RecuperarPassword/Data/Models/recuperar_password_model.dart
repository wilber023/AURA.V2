  // lib/features/RecuperarPassword/Data/Models/recuperar_password_model.dart

import '../../Domain/Entities/recuperar_password_entity.dart';

class RecuperarPasswordModel extends RecuperarPasswordEntity {
  RecuperarPasswordModel({
    required super.email,
    super.username,
    required super.success,
  });

  factory RecuperarPasswordModel.fromJson(Map<String, dynamic> json) {
    return RecuperarPasswordModel(
      email: json['email'] ?? '',
      username: json['username'],
      success: json['success'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'username': username,
      'success': success,
    };
  }
}
