// lib/features/Registro/Data/Models/registro_model.dart

import '../../Domain/Entities/registro_entity.dart';

class RegistroModel extends RegistroEntity {
  const RegistroModel({
    required super.username,
    required super.password,
    required super.email,
    super.intereses,
  });

  factory RegistroModel.fromJson(Map<String, dynamic> json) {
    return RegistroModel(
      username: json['username'] as String,
      password: json['password'] as String,
      email: json['email'] as String? ?? '',
      intereses: (json['intereses'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'email': email,
      'intereses': intereses,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  RegistroEntity toEntity() {
    return RegistroEntity(
      username: username,
      password: password,
      email: email,
      intereses: intereses,
    );
  }

  factory RegistroModel.fromEntity(RegistroEntity entity) {
    return RegistroModel(
      username: entity.username,
      password: entity.password,
      email: entity.email,
      intereses: entity.intereses,
    );
  }
}
