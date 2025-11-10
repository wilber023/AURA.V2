import '../Entities/ajustes_entity.dart';

abstract class AjustesRepository {
  Future<AjustesEntity> obtenerAjustes();
  Future<void> guardarAjustes(AjustesEntity ajustes);
  Future<void> cerrarSesion();
}
