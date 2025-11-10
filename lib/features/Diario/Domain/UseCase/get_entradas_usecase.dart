// lib/features/Diario/Domain/UseCases/get_entradas_usecase.dart
import '../Entities/entrada_diario.dart';
import '../Repositories/diario_repository.dart';

class GetEntradasUseCase {
  final DiarioRepository repository;
  GetEntradasUseCase(this.repository);

  Future<List<EntradaDiario>> execute() {
    return repository.getEntradas();
  }
}
