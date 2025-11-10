// lib/features/Diario/Data/Repositories/diario_repository_impl.dart
import 'package:aura_movil/features/Diario/Data/DataSources/diario_local_datasource.dart';

import '../../Domain/Entities/entrada_diario.dart';
import '../../Domain/Repositories/diario_repository.dart';

class DiarioRepositoryImpl implements DiarioRepository {
  final DiarioLocalDatasource localDatasource;

  DiarioRepositoryImpl(this.localDatasource);

  @override
  Future<List<EntradaDiario>> getEntradas() {
    return localDatasource.getEntradas();
  }

  @override
  Future<void> guardarEntradas(List<EntradaDiario> entradas) {
    return localDatasource.guardarEntradas(entradas);
  }
}
