// lib/features/Diario/Data/Datasources/diario_local_datasource.dart
import '../../Domain/Entities/entrada_diario.dart' as entity;

abstract class DiarioLocalDatasource {
  Future<List<entity.EntradaDiario>> getEntradas();
  Future<void> guardarEntradas(List<entity.EntradaDiario> entradas);
}
