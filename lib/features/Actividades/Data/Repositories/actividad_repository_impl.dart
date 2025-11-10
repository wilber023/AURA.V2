// lib/features/actividades/data/repositories/actividad_repository_impl.dart

import '../../Domain/Entities/actividad_entity.dart';
import '../../Domain/Repositories/actividad_repository.dart';
import '../DataSources/actividad_remote_datasource.dart';

class ActividadRepositoryImpl implements ActividadRepository {
  final ActividadRemoteDataSource remoteDataSource;

  ActividadRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ActividadEntity>> getActividades() async {
    final actividades = await remoteDataSource.getActividades();
    // Los modelos extends las entidades, se pueden retornar directamente
    return actividades;
  }

  @override
  Future<List<ActividadEntity>> getActividadesPorCategoria(String categoria) async {
    final actividades = await remoteDataSource.getActividadesPorCategoria(categoria);
    // Los modelos extends las entidades, se pueden retornar directamente
    return actividades;
  }
}
