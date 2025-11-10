// lib/features/Feed/Data/DataSources/feed_local_datasource.dart

import '../Models/post_model.dart';
import '../Models/historia_model.dart';

abstract class FeedLocalDataSource {
  Future<List<PostModel>> obtenerPosts();
  Future<List<HistoriaModel>> obtenerHistorias();
  Future<void> guardarPost(PostModel post);
  Future<PostModel> actualizarPost(PostModel post);
}

class FeedLocalDataSourceImpl implements FeedLocalDataSource {
  // Simulando datos locales
  final List<PostModel> _postsLocales = [
    PostModel(
      id: '1',
      usuario: 'GatoAnónimo7',
      avatar: '👤',
      tiempo: 'hace 2h',
      contenido: 'A veces me siento un poco solo, pero recordar los buenos momentos con amigos me ayuda a seguir adelante. ¿A ustedes qué les funciona?',
      imagen: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
      likes: 15,
      comentarios: 4,
      ubicacion: 'Tuxtla, Chiapas',
      categoria: 'Amigos',
      liked: false,
    ),
    PostModel(
      id: '2',
      usuario: 'MariposaAzul',
      avatar: '👤',
      tiempo: 'hace 5h',
      contenido: '¡Pequeña victoria del día! Terminé un proyecto que me estaba costando mucho. Celebrando con un buen libro y un té. ✨',
      imagen: null,
      likes: 28,
      comentarios: 9,
      ubicacion: 'Oaxaca',
      categoria: 'Público',
      liked: false,
    ),
  ];

  final List<HistoriaModel> _historiasLocales = [
    HistoriaModel(nombre: 'Tu Historia', avatar: '➕', color: '0xFF6C63FF'),
    HistoriaModel(nombre: 'LoboSolitario', avatar: '👤', color: '0xFF4834DF'),
    HistoriaModel(nombre: 'MariposaAzul', avatar: '👤', color: '0xFFE91E63'),
    HistoriaModel(nombre: 'LeónValiente', avatar: '👤', color: '0xFF9C27B0'),
  ];

  @override
  Future<List<PostModel>> obtenerPosts() async {
    // Simular delay de red
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_postsLocales);
  }

  @override
  Future<List<HistoriaModel>> obtenerHistorias() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_historiasLocales);
  }

  @override
  Future<void> guardarPost(PostModel post) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _postsLocales.insert(0, post);
  }

  @override
  Future<PostModel> actualizarPost(PostModel post) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _postsLocales.indexWhere((p) => p.id == post.id);
    if (index != -1) {
      _postsLocales[index] = post;
    }
    return post;
  }
}
