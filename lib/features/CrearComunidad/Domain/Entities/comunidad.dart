class Comunidad {
  final String? id;
  final String nombre;
  final String descripcion;
  final String imagenUrl;
  final String categoria;
  final List<String> tags;
  final bool esPublica;
  final DateTime fechaCreacion;

  Comunidad({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.imagenUrl,
    required this.categoria,
    required this.tags,
    required this.esPublica,
    required this.fechaCreacion,
  });

  Comunidad copyWith({
    String? id,
    String? nombre,
    String? descripcion,
    String? imagenUrl,
    String? categoria,
    List<String>? tags,
    bool? esPublica,
    DateTime? fechaCreacion,
  }) {
    return Comunidad(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      imagenUrl: imagenUrl ?? this.imagenUrl,
      categoria: categoria ?? this.categoria,
      tags: tags ?? this.tags,
      esPublica: esPublica ?? this.esPublica,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
    );
  }
}
