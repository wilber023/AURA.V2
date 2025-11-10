// lib/features/detalle_actividad/domain/repositories/actividad_repository.dart

import '../Entities/actividad_entity.dart';

abstract class ActividadRepository {
  Future<ActividadEntity> obtenerDetalleActividad(String actividadId);
  Future<bool> registrarInteresEnActividad(String actividadId, String userId);
  Future<bool> cancelarRegistroActividad(String actividadId, String userId);
  Future<List<ResenaEntity>> obtenerResenas(String actividadId);
}
