// lib/features/actividades/data/datasources/actividad_local_datasource.dart

import '../models/actividad_model.dart';

abstract class ActividadLocalDataSource {
  Future<List<ActividadModel>> getActividades();
  Future<List<ActividadModel>> getActividadesPorCategoria(String categoria);
}

class ActividadLocalDataSourceImpl implements ActividadLocalDataSource {
  final List<Map<String, dynamic>> _actividadesData = [
    {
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
      'titulo': 'Grupo de Meditación',
      'organizacion': 'Salud Mental Joven',
      'imagen': 'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?w=400&h=300&fit=crop',
      'distancia': 'A 0.8 km',
      'rating': 4.7,
      'resenas': 18,
      'tags': ['Gratis', 'Principiantes'],
      'categoria': 'Social',
    },
    {
      'titulo': 'Fútbol Comunitario',
      'organizacion': 'Deportes Unidos',
      'imagen': 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=400&h=300&fit=crop',
      'distancia': 'A 2.1 km',
      'rating': 4.6,
      'resenas': 28,
      'tags': ['Gratis', '16-28 años', 'Mixto'],
      'categoria': 'Deporte',
    },
  ];

  @override
  Future<List<ActividadModel>> getActividades() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _actividadesData.map((data) => ActividadModel.fromJson(data)).toList();
  }

  @override
  Future<List<ActividadModel>> getActividadesPorCategoria(String categoria) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _actividadesData
        .where((data) => data['categoria'] == categoria)
        .map((data) => ActividadModel.fromJson(data))
        .toList();
  }
}
