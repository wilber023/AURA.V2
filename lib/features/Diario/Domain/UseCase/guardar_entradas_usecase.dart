// lib/features/Diario/Domain/UseCases/guardar_entradas_usecase.dart
import '../Entities/entrada_diario.dart';
import '../Repositories/diario_repository.dart';

class GuardarEntradasUseCase {
  final DiarioRepository repository;
  GuardarEntradasUseCase(this.repository);

  Future<void> execute(List<EntradaDiario> entradas) {
    return repository.guardarEntradas(entradas);
  }
}
