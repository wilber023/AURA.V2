// lib/features/detalle_actividad/data/datasources/actividad_remote_datasource.dart

import '../models/actividad_model.dart';

abstract class ActividadRemoteDataSource {
  Future<ActividadModel> obtenerDetalleActividad(String actividadId);
  Future<bool> registrarInteres(String actividadId, String userId);
  Future<bool> cancelarRegistro(String actividadId, String userId);
  Future<List<ResenaModel>> obtenerResenas(String actividadId);
}

class ActividadRemoteDataSourceImpl implements ActividadRemoteDataSource {
  // Aquí iría tu cliente HTTP (Dio, http, etc.)
  // final Dio dio;
  
  ActividadRemoteDataSourceImpl();

  @override
  Future<ActividadModel> obtenerDetalleActividad(String actividadId) async {
    // TODO: Implementar llamada a API
    // final response = await dio.get('/actividades/$actividadId');
    // return ActividadModel.fromJson(response.data);
    
    throw UnimplementedError();
  }

  @override
  Future<bool> registrarInteres(String actividadId, String userId) async {
    // TODO: Implementar llamada a API
    // final response = await dio.post('/actividades/$actividadId/registrar', 
    //   data: {'userId': userId});
    // return response.statusCode == 200;
    
    throw UnimplementedError();
  }

  @override
  Future<bool> cancelarRegistro(String actividadId, String userId) async {
    // TODO: Implementar llamada a API
    throw UnimplementedError();
  }

  @override
  Future<List<ResenaModel>> obtenerResenas(String actividadId) async {
    // TODO: Implementar llamada a API
    throw UnimplementedError();
  }
}
