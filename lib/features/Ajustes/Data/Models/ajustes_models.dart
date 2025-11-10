import '../../Domain/Entities/ajustes_entity.dart';

class AjustesModel extends AjustesEntity {
  AjustesModel({
    required super.autenticacionDosFact,
    required super.notificacionesPush,
    required super.sonidosVibraciones,
  });

  factory AjustesModel.fromJson(Map<String, dynamic> json) {
    return AjustesModel(
      autenticacionDosFact: json['autenticacionDosFact'] ?? false,
      notificacionesPush: json['notificacionesPush'] ?? true,
      sonidosVibraciones: json['sonidosVibraciones'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'autenticacionDosFact': autenticacionDosFact,
      'notificacionesPush': notificacionesPush,
      'sonidosVibraciones': sonidosVibraciones,
    };
  }

  factory AjustesModel.fromEntity(AjustesEntity entity) {
    return AjustesModel(
      autenticacionDosFact: entity.autenticacionDosFact,
      notificacionesPush: entity.notificacionesPush,
      sonidosVibraciones: entity.sonidosVibraciones,
    );
  }
}
