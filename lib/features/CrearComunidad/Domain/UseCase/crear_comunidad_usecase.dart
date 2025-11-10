import 'dart:io';
import '../entities/comunidad.dart';
import '../repositories/comunidad_repository.dart';

class CrearComunidadUseCase {
  final ComunidadRepository repository;

  CrearComunidadUseCase(this.repository);

  Future<Comunidad> call({
    required String nombre,
    required String descripcion,
    required File imagen,
    required String categoria,
    required List<String> tags,
    required bool esPublica,
  }) async {
    // Validaciones de negocio
    if (nombre.isEmpty) {
      throw Exception('El nombre no puede estar vacío');
    }

    if (descripcion.isEmpty) {
      throw Exception('La descripción no puede estar vacía');
    }

    if (descripcion.length > 200) {
      throw Exception('La descripción no puede tener más de 200 caracteres');
    }

    return await repository.crearComunidad(
      nombre: nombre,
      descripcion: descripcion,
      imagen: imagen,
      categoria: categoria,
      tags: tags,
      esPublica: esPublica,
    );
  }
}
