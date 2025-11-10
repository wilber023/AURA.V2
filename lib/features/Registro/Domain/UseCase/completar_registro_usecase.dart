// lib/features/Registro/Domain/UseCases/completar_registro_usecase.dart

import 'package:aura_movil/features/Registro/Domain/Repositories/registro_repository.dart';

class CompletarRegistroUseCase {
  final RegistroRepository repository;

  CompletarRegistroUseCase(this.repository);

  Future<bool> call({
    required String username,
    required List<String> intereses,
  }) async {
    return await repository.completarRegistro(
      username: username,
      intereses: intereses,
    );
  }
}
