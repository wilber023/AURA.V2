// lib/features/conversacion_aura/data/repositories/conversacion_repository_impl.dart

import '../../Domain/Entities/mensaje_chat.dart';
import '../../Domain/Repositories/conversacion_repository.dart';
import '../DataSources/conversacion_remote_datasource.dart';

class ConversacionRepositoryImpl implements ConversacionRepository {
  final ConversacionRemoteDataSource remoteDataSource;

  ConversacionRepositoryImpl(this.remoteDataSource);

  @override
  Future<Map<String, List<MensajeChat>>> obtenerTodasConversaciones() async {
    final mensajes = await remoteDataSource.obtenerTodosMensajes();
    
    // Agrupar mensajes por conversación
    final Map<String, List<MensajeChat>> agrupados = {};
    for (var mensaje in mensajes) {
      if (!agrupados.containsKey(mensaje.conversacionId)) {
        agrupados[mensaje.conversacionId] = [];
      }
      agrupados[mensaje.conversacionId]!.add(mensaje);
    }
    
    return agrupados;
  }

  @override
  Future<void> eliminarConversacion(String conversacionId) async {
    await remoteDataSource.eliminarMensajesPorConversacion(conversacionId);
  }

  @override
  Future<String> crearNuevaConversacion() async {
    return await remoteDataSource.crearNuevaConversacion();
  }

  @override
  Future<List<MensajeChat>> obtenerMensajesPorConversacion(String conversacionId) async {
    final mensajes = await remoteDataSource.obtenerMensajesPorConversacion(conversacionId);
    // Los modelos extends las entidades, se pueden retornar directamente
    return mensajes;
  }
}
