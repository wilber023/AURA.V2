class GrupoEntity {
  final String nombre;
  final int miembros;
  final String imagen;
  final String descripcion;
  final String? ultimaActividad;
  final String? categoria;

  GrupoEntity({
    required this.nombre,
    required this.miembros,
    required this.imagen,
    required this.descripcion,
    this.ultimaActividad,
    this.categoria,
  });
}
