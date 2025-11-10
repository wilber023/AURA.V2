// lib/features/Feed/feed_injection.dart

import 'package:aura_movil/features/Feed/Data/DataSources/feed_local_datasource.dart';
import 'package:aura_movil/features/Feed/Data/DataSources/feed_remote_data_source.dart';
import 'package:aura_movil/features/Feed/Data/Repositories/feed_repository_impl.dart';
import 'package:aura_movil/features/Feed/Domain/UseCase/obtener_historias_usecase.dart';
import 'package:aura_movil/features/Feed/Domain/UseCase/obtener_posts_usecase.dart';
import 'package:aura_movil/features/Feed/Domain/UseCase/toggle_like_usecase.dart';
import 'package:aura_movil/features/Feed/Presentation/Providers/feed_provider.dart';
import 'package:aura_movil/Core/Network/dio_client.dart';

class FeedInjection {
  static FeedProvider provideFeedProvider() {
    // DataSources
    final dioClient = DioClient();
    final localDataSource = FeedLocalDataSourceImpl();
    final remoteDataSource = FeedRemoteDataSourceImpl(dioClient);
    
    // Repository
    final repository = FeedRepositoryImpl(
      localDataSource: localDataSource,
      remoteDataSource: remoteDataSource,
    );
    
    // Use Cases
    final obtenerPostsUseCase = ObtenerPostsUseCase(repository);
    final obtenerHistoriasUseCase = ObtenerHistoriasUseCase(repository);
    final toggleLikeUseCase = ToggleLikeUseCase(repository);
    
    // Provider
    return FeedProvider(
      obtenerPostsUseCase: obtenerPostsUseCase,
      obtenerHistoriasUseCase: obtenerHistoriasUseCase,
      toggleLikeUseCase: toggleLikeUseCase,
    );
  }
}
