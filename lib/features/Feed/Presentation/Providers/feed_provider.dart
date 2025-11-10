// lib/features/Feed/Presentation/Providers/feed_provider.dart

import 'package:flutter/material.dart';
import '../../Domain/Entities/post_entity.dart';
import '../../Domain/Entities/historia_entity.dart';
import '../../Domain/UseCase/obtener_posts_usecase.dart';
import '../../Domain/UseCase/obtener_historias_usecase.dart';
import '../../Domain/UseCase/toggle_like_usecase.dart';

class FeedProvider extends ChangeNotifier {
  final ObtenerPostsUseCase obtenerPostsUseCase;
  final ObtenerHistoriasUseCase obtenerHistoriasUseCase;
  final ToggleLikeUseCase toggleLikeUseCase;

  FeedProvider({
    required this.obtenerPostsUseCase,
    required this.obtenerHistoriasUseCase,
    required this.toggleLikeUseCase,
  });

  List<PostEntity> _posts = [];
  List<HistoriaEntity> _historias = [];
  bool _isLoading = false;
  String? _error;

  List<PostEntity> get posts => _posts;
  List<HistoriaEntity> get historias => _historias;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> cargarDatos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _posts = await obtenerPostsUseCase();
      _historias = await obtenerHistoriasUseCase();
    } catch (e) {
      _error = 'Error al cargar los datos: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleLike(int index) async {
    try {
      final post = _posts[index];
      final newLikedState = !post.liked;
      
      final updatedPost = await toggleLikeUseCase(post.id, newLikedState);
      _posts[index] = updatedPost;
      notifyListeners();
    } catch (e) {
      _error = 'Error al dar like: $e';
      notifyListeners();
    }
  }

  void agregarPost(PostEntity post) {
    _posts.insert(0, post);
    notifyListeners();
  }
}
