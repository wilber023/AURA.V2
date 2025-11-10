// lib/features/Feed/Domain/UseCase/toggle_like_usecase.dart

import '../Entities/post_entity.dart';
import '../Repositories/feed_repository.dart';

class ToggleLikeUseCase {
  final FeedRepository repository;

  ToggleLikeUseCase(this.repository);

  Future<PostEntity> call(String postId, bool liked) async {
    return await repository.toggleLike(postId, liked);
  }
}
