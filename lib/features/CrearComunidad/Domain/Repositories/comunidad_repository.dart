import 'dart:io';
import '../entities/comunidad.dart';

abstract class ComunidadRepository {
  Future<Comunidad> crearComunidad({
    required String nombre,
    required String descripcion,
    required File imagen,
    required String categoria,
    required List<String> tags,
    required bool esPublica,
  });

  Future<List<Comunidad>> obtenerComunidades();
  
  Future<Comunidad> obtenerComunidadPorId(String id);
  
  Future<void> actualizarComunidad(Comunidad comunidad);
  
  Future<void> eliminarComunidad(String id);
}
