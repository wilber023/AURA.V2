// lib/features/Feed/Domain/UseCase/obtener_posts_usecase.dart

import '../Entities/post_entity.dart';
import '../Repositories/feed_repository.dart';

class ObtenerPostsUseCase {
  final FeedRepository repository;

  ObtenerPostsUseCase(this.repository);

  Future<List<PostEntity>> call() async {
    return await repository.obtenerPosts();
  }
}
