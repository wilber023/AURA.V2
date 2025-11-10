class AjustesEntity {
  final bool autenticacionDosFact;
  final bool notificacionesPush;
  final bool sonidosVibraciones;

  AjustesEntity({
    required this.autenticacionDosFact,
    required this.notificacionesPush,
    required this.sonidosVibraciones,
  });

  AjustesEntity copyWith({
    bool? autenticacionDosFact,
    bool? notificacionesPush,
    bool? sonidosVibraciones,
  }) {
    return AjustesEntity(
      autenticacionDosFact: autenticacionDosFact ?? this.autenticacionDosFact,
      notificacionesPush: notificacionesPush ?? this.notificacionesPush,
      sonidosVibraciones: sonidosVibraciones ?? this.sonidosVibraciones,
    );
  }
}
