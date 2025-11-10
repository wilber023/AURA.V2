// lib/features/Registro/Data/Models/interes_model.dart

import '../../Domain/Entities/interes_entity.dart';

class InteresModel extends InteresEntity {
  const InteresModel({
    required super.nombre,
    required super.icono,
  });

  factory InteresModel.fromJson(Map<String, dynamic> json) {
    return InteresModel(
      nombre: json['nombre'] as String,
      icono: json['icono'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'icono': icono,
    };
  }

  InteresEntity toEntity() {
    return InteresEntity(
      nombre: nombre,
      icono: icono,
    );
  }
}
