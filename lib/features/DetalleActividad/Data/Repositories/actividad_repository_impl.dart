// lib/features/detalle_actividad/data/repositories/actividad_repository_impl.dart

import '../../Domain/Entities/actividad_entity.dart';
import '../../Domain/Repositories/actividad_repository.dart';
import '../DataSources/actividad_remote_datasource.dart';

class ActividadRepositoryImpl implements ActividadRepository {
  final ActividadRemoteDataSource remoteDataSource;

  ActividadRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ActividadEntity> obtenerDetalleActividad(String actividadId) async {
    try {
      final actividadModel = await remoteDataSource.obtenerDetalleActividad(actividadId);
      // El modelo extends la entidad, cast explícito
      return actividadModel as ActividadEntity;
    } catch (e) {
      throw Exception('Error al obtener detalle de actividad: $e');
    }
  }

  @override
  Future<bool> registrarInteresEnActividad(String actividadId, String userId) async {
    try {
      return await remoteDataSource.registrarInteres(actividadId, userId);
    } catch (e) {
      throw Exception('Error al registrar interés: $e');
    }
  }

  @override
  Future<bool> cancelarRegistroActividad(String actividadId, String userId) async {
    try {
      return await remoteDataSource.cancelarRegistro(actividadId, userId);
    } catch (e) {
      throw Exception('Error al cancelar registro: $e');
    }
  }

  @override
  Future<List<ResenaEntity>> obtenerResenas(String actividadId) async {
    try {
      final resenasModel = await remoteDataSource.obtenerResenas(actividadId);
      // Los modelos extends las entidades, cast explícito
      return resenasModel.cast<ResenaEntity>();
    } catch (e) {
      throw Exception('Error al obtener reseñas: $e');
    }
  }
}
