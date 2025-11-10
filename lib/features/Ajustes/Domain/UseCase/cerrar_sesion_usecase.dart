import '../Repositories/ajustes_repository.dart';

class CerrarSesionUseCase {
  final AjustesRepository repository;

  CerrarSesionUseCase(this.repository);

  Future<void> call() async {
    await repository.cerrarSesion();
  }
}
