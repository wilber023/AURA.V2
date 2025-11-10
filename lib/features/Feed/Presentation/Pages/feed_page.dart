// lib/features/Feed/Presentation/Pages/feed_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aura_movil/features/CrearPoust/Presentation/Pages/crear_poust_page.dart';
import '../Providers/feed_provider.dart';
import '../Widgets/historia_widget.dart';
import '../Widgets/post_card_widget.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  @override
  void initState() {
    super.initState();
    // Cargar datos al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FeedProvider>().cargarDatos();
    });
  }

  void _irACrearPost() async {
    final nuevoPost = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CrearPoustPage()),
    );

    if (nuevoPost != null && mounted) {
      context.read<FeedProvider>().agregarPost(nuevoPost);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Historias
            _buildHistorias(),

            const Divider(height: 1),

            // Feed de posts
            _buildFeed(),
          ],
        ),
      ),
      
      // Botón flotante para crear post
      floatingActionButton: FloatingActionButton(
        onPressed: _irACrearPost,
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add, size: 32),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Avatar del usuario
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF4DB6AC),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          
          // Barra de búsqueda
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Icon(Icons.search, color: Colors.grey[600], size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Buscar contenido...',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          
          // Notificaciones
          Stack(
            children: [
              Icon(Icons.notifications_outlined, size: 28, color: Colors.grey[800]),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFA726),
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          
          // Mensajes
          Icon(Icons.chat_bubble_outline, size: 28, color: Colors.grey[800]),
        ],
      ),
    );
  }

  Widget _buildHistorias() {
    return Consumer<FeedProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        return SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: provider.historias.length,
            itemBuilder: (context, index) {
              final historia = provider.historias[index];
              return HistoriaWidget(
                historia: historia,
                esPropia: index == 0,
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildFeed() {
    return Expanded(
      child: Consumer<FeedProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.error!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.cargarDatos(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (provider.posts.isEmpty) {
            return const Center(
              child: Text('No hay posts disponibles'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: provider.posts.length,
            itemBuilder: (context, index) {
              final post = provider.posts[index];
              return PostCardWidget(
                post: post,
                onLike: () => provider.toggleLike(index),
              );
            },
          );
        },
      ),
    );
  }
}
