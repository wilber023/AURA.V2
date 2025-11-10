// lib/features/Feed/Data/Repositories/feed_repository_impl.dart

import '../../Domain/Entities/post_entity.dart';
import '../../Domain/Entities/historia_entity.dart';
import '../../Domain/Repositories/feed_repository.dart';
import '../DataSources/feed_local_datasource.dart';
import '../DataSources/feed_remote_data_source.dart';
import '../Models/post_model.dart';

class FeedRepositoryImpl implements FeedRepository {
  final FeedLocalDataSource localDataSource;
  final FeedRemoteDataSource remoteDataSource;

  FeedRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<List<PostEntity>> obtenerPosts() async {
    try {
      // Intentar obtener de la API remota
      final remotePosts = await remoteDataSource.obtenerPublicaciones();
      return remotePosts;
    } catch (e) {
      // Si falla, intentar obtener de datos locales como respaldo
      try {
        return await localDataSource.obtenerPosts();
      } catch (localError) {
        throw Exception('Error al cargar publicaciones: $e');
      }
    }
  }

  @override
  Future<List<HistoriaEntity>> obtenerHistorias() async {
    // Las historias siguen siendo locales por ahora
    return await localDataSource.obtenerHistorias();
  }

  @override
  Future<PostEntity> toggleLike(String postId, bool liked) async {
    try {
      if (liked) {
        await remoteDataSource.darLikePublicacion(postId);
      } else {
        await remoteDataSource.quitarLikePublicacion(postId);
      }
      
      // Obtener la publicación actualizada
      final updatedPost = await remoteDataSource.obtenerPublicacionPorId(postId);
      return updatedPost;
    } catch (e) {
      throw Exception('Error al actualizar like: $e');
    }
  }

  @override
  Future<void> agregarPost(PostEntity post) async {
    // Los posts se agregan via CrearPoust, aquí solo actualizamos la lista local si es necesario
    final postModel = PostModel.fromEntity(post);
    await localDataSource.guardarPost(postModel);
  }
}
