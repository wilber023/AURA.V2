// lib/features/Registro/Domain/Entities/interes_entity.dart

class InteresEntity {
  final String nombre;
  final String icono;

  const InteresEntity({
    required this.nombre,
    required this.icono,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InteresEntity && other.nombre == nombre;
  }

  @override
  int get hashCode => nombre.hashCode;
}
