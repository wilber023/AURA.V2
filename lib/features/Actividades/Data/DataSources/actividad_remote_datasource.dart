// lib/features/Actividades/Data/DataSources/actividad_remote_datasource.dart

import 'package:aura_movil/Core/Network/dio_client.dart';
import '../Models/actividad_model.dart';

abstract class ActividadRemoteDataSource {
  Future<List<ActividadModel>> getActividades();
  Future<List<ActividadModel>> getActividadesPorCategoria(String categoria);
}

class ActividadRemoteDataSourceImpl implements ActividadRemoteDataSource {
  final DioClient dioClient;

  ActividadRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<ActividadModel>> getActividades() async {
    try {
      // TODO: Integrar con API del microservicio
      // Endpoint: GET /api/v1/activities
      final response = await dioClient.dio.get('/activities');
      
      final List<dynamic> activitiesJson = response.data['activities'] ?? [];
      return activitiesJson.map((json) => ActividadModel.fromJson(json)).toList();
    } catch (e) {
      // Fallback: retornar actividades de ejemplo
      return _getActividadesEjemplo();
    }
  }

  @override
  Future<List<ActividadModel>> getActividadesPorCategoria(String categoria) async {
    try {
      // TODO: Integrar con API del microservicio
      // Endpoint: GET /api/v1/activities?category={categoria}
      final response = await dioClient.dio.get('/activities', queryParameters: {
        'category': categoria == 'Todos' ? null : categoria.toLowerCase(),
      });
      
      final List<dynamic> activitiesJson = response.data['activities'] ?? [];
      return activitiesJson.map((json) => ActividadModel.fromJson(json)).toList();
    } catch (e) {
      // Fallback: filtrar actividades de ejemplo
      final todas = _getActividadesEjemplo();
      if (categoria == 'Todos') return todas;
      return todas.where((a) => a.categoria.toLowerCase() == categoria.toLowerCase()).toList();
    }
  }

  List<ActividadModel> _getActividadesEjemplo() {
    final List<Map<String, dynamic>> actividadesData = [
      {
        'id': '1',
        'titulo': 'Taller de Arte Urbano',
        'organizacion': 'Organización XYZ',
        'imagen': 'https://images.unsplash.com/photo-1460661419201-fd4cecdf8a8b?w=400&h=300&fit=crop',
        'distancia': 'A 2.3 km',
        'rating': 4.5,
        'resenas': 24,
        'tags': ['Gratis', '16-25 años', 'Inclusivo'],
        'categoria': 'Arte',
      },
      {
        'id': '2',
        'titulo': 'Clase de Yoga al Aire Libre',
        'organizacion': 'Centro Comunitario',
        'imagen': 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400&h=300&fit=crop',
        'distancia': 'A 1.5 km',
        'rating': 4.8,
        'resenas': 32,
        'tags': ['Bajo costo', 'Todas las edades'],
        'categoria': 'Deporte',
      },
      {
        'id': '3',
        'titulo': 'Taller de Mindfulness',
        'organizacion': 'Centro Bienestar',
        'imagen': 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400&h=300&fit=crop',
        'distancia': 'A 3.8 km',
        'rating': 4.9,
        'resenas': 45,
        'tags': ['Gratis', '15-30 años', 'Online'],
        'categoria': 'Social',
      },
      {
        'id': '4',
        'titulo': 'Grupo de Meditación',
        'organizacion': 'Salud Mental Joven',
        'imagen': 'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?w=400&h=300&fit=crop',
        'distancia': 'A 0.8 km',
        'rating': 4.7,
        'resenas': 18,
        'tags': ['Gratis', 'Principiantes'],
        'categoria': 'Social',
      },
    ];

    return actividadesData.map((data) => ActividadModel.fromJson(data)).toList();
  }
}
