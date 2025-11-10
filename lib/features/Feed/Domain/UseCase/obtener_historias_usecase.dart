// lib/features/Feed/Domain/UseCase/obtener_historias_usecase.dart

import '../Entities/historia_entity.dart';
import '../Repositories/feed_repository.dart';

class ObtenerHistoriasUseCase {
  final FeedRepository repository;

  ObtenerHistoriasUseCase(this.repository);

  Future<List<HistoriaEntity>> call() async {
    return await repository.obtenerHistorias();
  }
}
