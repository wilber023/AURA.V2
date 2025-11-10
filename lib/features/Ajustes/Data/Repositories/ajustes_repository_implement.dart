import 'package:aura_movil/features/Ajustes/Data/Models/ajustes_models.dart';

import '../../Domain/Entities/ajustes_entity.dart';
import '../../Domain/Repositories/ajustes_repository.dart';
import '../DataSources/ajustes_local_datasource.dart';
 

class AjustesRepositoryImpl implements AjustesRepository {
  final AjustesLocalDataSource localDataSource;

  AjustesRepositoryImpl({required this.localDataSource});

  @override
  Future<AjustesEntity> obtenerAjustes() async {
    try {
      return await localDataSource.obtenerAjustes();
    } catch (e) {
      throw Exception('Error al obtener ajustes: $e');
    }
  }

  @override
  Future<void> guardarAjustes(AjustesEntity ajustes) async {
    try {
      final model = AjustesModel.fromEntity(ajustes);
      await localDataSource.guardarAjustes(model);
    } catch (e) {
      throw Exception('Error al guardar ajustes: $e');
    }
  }

  @override
  Future<void> cerrarSesion() async {
    try {
      await localDataSource.limpiarDatos();
    } catch (e) {
      throw Exception('Error al cerrar sesión: $e');
    }
  }
}
