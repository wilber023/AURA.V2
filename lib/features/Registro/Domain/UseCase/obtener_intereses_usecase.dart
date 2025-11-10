// lib/features/Registro/Domain/UseCases/obtener_intereses_usecase.dart

import 'package:aura_movil/features/Registro/Domain/Repositories/registro_repository.dart';

import '../Entities/interes_entity.dart';

class ObtenerInteresesUseCase {
  final RegistroRepository repository;

  ObtenerInteresesUseCase(this.repository);

  Future<List<InteresEntity>> call() async {
    return await repository.obtenerInteresesDisponibles();  
  }
}
