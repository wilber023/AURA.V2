// lib/core/di/injection_chat.dart

import 'package:get_it/get_it.dart';

import '../../features/ChatAura/Data/DataSource/chat_local_datasource.dart';
import '../../features/ChatAura/Data/Repositories/chat_repository_impl.dart';
import '../../features/ChatAura/Domain/Repositories/chat_repository.dart';
import '../../features/ChatAura/Domain/UseCase/eliminar_conversacion_usecase.dart';
import '../../features/ChatAura/Domain/UseCase/enviar_mensaje_usecase.dart';
import '../../features/ChatAura/Domain/UseCase/obtener_mensajes_usecase.dart';
import '../../features/ChatAura/Presentation/Providers/chat_provider.dart'; 
final sl = GetIt.instance;

Future<void> init() async {
  // Providers
  sl.registerFactory(
    () => ChatProvider(
      obtenerMensajesUseCase: sl(),
      enviarMensajeUseCase: sl(),
      eliminarConversacionUseCase: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => ObtenerMensajesUseCase(sl()));
  sl.registerLazySingleton(() => EnviarMensajeUseCase(sl()));
  sl.registerLazySingleton(() => EliminarConversacionUseCase(sl()));

 // Repositories
sl.registerLazySingleton(
  () => ChatRepositoryImpl(sl()) as ChatRepository,
);

  // Data Sources
  sl.registerLazySingleton<ChatLocalDataSource>(
    () => ChatLocalDataSourceImpl(),
  );
}
 
