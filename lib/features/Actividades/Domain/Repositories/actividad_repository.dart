// lib/features/actividades/domain/repositories/actividad_repository.dart

import '../Entities/actividad_entity.dart';

abstract class ActividadRepository {
  Future<List<ActividadEntity>> getActividades();
  Future<List<ActividadEntity>> getActividadesPorCategoria(String categoria);
}
