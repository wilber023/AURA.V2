import '../DataSource/chat_local_datasource.dart';
import '../../Domain/Entities/mensaje_entity.dart' as EntityMsg;
import '../../Domain/Repositories/chat_repository.dart';
import '../Models/mensaje_chat.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatLocalDataSource localDataSource;

  ChatRepositoryImpl(this.localDataSource);

  @override
  Future<List<EntityMsg.MensajeEntity>> obtenerMensajes(String conversacionId) async {
    final mensajes = await localDataSource.obtenerMensajes(conversacionId);
    return mensajes.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> guardarMensaje(EntityMsg.MensajeEntity mensaje, String conversacionId) async {
    final mensajeModel = MensajeChat.fromEntity(mensaje);
    await localDataSource.guardarMensaje(mensajeModel, conversacionId);
  }

  @override
  Future<void> eliminarConversacion(String conversacionId) async {
    await localDataSource.eliminarConversacion(conversacionId);
  }

  @override
  Future<Map<String, List<EntityMsg.MensajeEntity>>> obtenerTodasConversaciones() async {
    final conversaciones = await localDataSource.obtenerTodasConversaciones();
    return conversaciones.map(
      (key, value) => MapEntry(
        key,
        value.map((m) => m.toEntity()).toList(),
      ),
    );
  }

  @override
  Future<EntityMsg.MensajeEntity> generarRespuestaIA(String mensaje, String conversacionId) async {
    final nivelRiesgo = NivelRiesgo.analizar(mensaje);
    final respuesta = NivelRiesgo.generarRespuesta(nivelRiesgo);

    final mensajeIA = MensajeChat(
      id: '_ia_',
      contenido: respuesta,
      esUsuario: false,
      timestamp: DateTime.now(),
      nivelRiesgo: nivelRiesgo,
    );

    return mensajeIA.toEntity();
  }
}

