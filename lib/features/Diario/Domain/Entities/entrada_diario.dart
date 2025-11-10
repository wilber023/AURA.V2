// lib/features/Diario/Domain/Entities/entrada_diario.dart

class EntradaDiario {
  final String id;
  final DateTime fecha;
  final String emocion;
  final int intensidad;
  final String notas;

  EntradaDiario({
    required this.id,
    required this.fecha,
    required this.emocion,
    required this.intensidad,
    required this.notas,
  });
}
