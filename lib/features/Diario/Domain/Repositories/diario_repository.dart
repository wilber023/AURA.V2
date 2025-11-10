// lib/features/Diario/Domain/Repositories/diario_repository.dart
import '../Entities/entrada_diario.dart';

abstract class DiarioRepository {
  Future<List<EntradaDiario>> getEntradas();
  Future<void> guardarEntradas(List<EntradaDiario> entradas);
}
