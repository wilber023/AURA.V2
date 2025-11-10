// lib/features/Feed/Domain/Repositories/feed_repository.dart

import '../Entities/post_entity.dart';
import '../Entities/historia_entity.dart';

abstract class FeedRepository {
  Future<List<PostEntity>> obtenerPosts();
  Future<List<HistoriaEntity>> obtenerHistorias();
  Future<PostEntity> toggleLike(String postId, bool liked);
  Future<void> agregarPost(PostEntity post);
}
