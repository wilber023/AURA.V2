// lib/models/entrada_diario.dart (Tu modelo de 'storage')
import 'package:aura_movil/features/Diario/Domain/Entities/entrada_diario.dart' as entity;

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

  // --- MAPPERS ---

  // Convierte una Entidad (de Domain) a un Modelo (para Storage)
  factory EntradaDiario.fromEntity(entity.EntradaDiario entity) {
    return EntradaDiario(
      id: entity.id,
      fecha: entity.fecha,
      emocion: entity.emocion,
      intensidad: entity.intensidad,
      notas: entity.notas,
    );
  }

  // Convierte este Modelo (de Storage) a una Entidad (para Domain)
  entity.EntradaDiario toEntity() {
    return entity.EntradaDiario(
      id: id,
      fecha: fecha,
      emocion: emocion,
      intensidad: intensidad,
      notas: notas,
    );
  }

  // --- Serialización (Asumiendo que usas JSON para SecureStorage) ---
  
  factory EntradaDiario.fromJson(Map<String, dynamic> json) {
    return EntradaDiario(
      id: json['id'],
      fecha: DateTime.parse(json['fecha']),
      emocion: json['emocion'],
      intensidad: json['intensidad'],
      notas: json['notas'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fecha': fecha.toIso8601String(),
      'emocion': emocion,
      'intensidad': intensidad,
      'notas': notas,
    };
  }
}
