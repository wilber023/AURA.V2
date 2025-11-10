// lib/features/Feed/Data/Models/historia_model.dart

import '../../Domain/Entities/historia_entity.dart';

class HistoriaModel extends HistoriaEntity {
  HistoriaModel({
    required super.nombre,
    required super.avatar,
    required super.color,
  });

  factory HistoriaModel.fromJson(Map<String, dynamic> json) {
    return HistoriaModel(
      nombre: json['nombre'],
      avatar: json['avatar'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'avatar': avatar,
      'color': color,
    };
  }
}
