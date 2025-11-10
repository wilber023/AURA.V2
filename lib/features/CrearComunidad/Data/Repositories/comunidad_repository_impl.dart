import 'dart:io';
import '../../domain/entities/comunidad.dart';
import '../../domain/repositories/comunidad_repository.dart';
import '../datasources/comunidad_remote_datasource.dart';

class ComunidadRepositoryImpl implements ComunidadRepository {
  final ComunidadRemoteDataSource remoteDataSource;

  ComunidadRepositoryImpl(this.remoteDataSource);

  @override
  Future<Comunidad> crearComunidad({
    required String nombre,
    required String descripcion,
    required File imagen,
    required String categoria,
    required List<String> tags,
    required bool esPublica,
  }) async {
    try {
      final comunidadModel = await remoteDataSource.crearComunidad(
        nombre: nombre,
        descripcion: descripcion,
        imagen: imagen,
        categoria: categoria,
        tags: tags,
        esPublica: esPublica,
      );
      return comunidadModel.toEntity();
    } catch (e) {
      throw Exception('Error al crear comunidad: $e');
    }
  }

  @override
  Future<List<Comunidad>> obtenerComunidades() async {
    try {
      final comunidades = await remoteDataSource.obtenerComunidades();
      return comunidades.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Error al obtener comunidades: $e');
    }
  }

  @override
  Future<Comunidad> obtenerComunidadPorId(String id) async {
    try {
      final comunidad = await remoteDataSource.obtenerComunidadPorId(id);
      return comunidad.toEntity();
    } catch (e) {
      throw Exception('Error al obtener comunidad: $e');
    }
  }

  @override
  Future<void> actualizarComunidad(Comunidad comunidad) async {
    try {
      // Convertir entity a model y actualizar
      throw UnimplementedError();
    } catch (e) {
      throw Exception('Error al actualizar comunidad: $e');
    }
  }

  @override
  Future<void> eliminarComunidad(String id) async {
    try {
      await remoteDataSource.eliminarComunidad(id);
    } catch (e) {
      throw Exception('Error al eliminar comunidad: $e');
    }
  }
}
