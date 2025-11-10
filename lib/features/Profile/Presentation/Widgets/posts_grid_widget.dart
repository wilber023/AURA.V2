import 'package:flutter/material.dart';

class PostsGridWidget extends StatelessWidget {
  const PostsGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imagenes = [
      'https://images.unsplash.com/photo-1506905925346-21bda4d32df4',
      'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b',
      'https://images.unsplash.com/photo-1499209974431-9dddcece7f88',
      'https://images.unsplash.com/photo-1522202176988-66273c2fd55f',
      'https://images.unsplash.com/photo-1481627834876-b7833e8f5570',
      'https://images.unsplash.com/photo-1519681393784-d120267933ba',
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(2),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: imagenes.length,
      itemBuilder: (context, index) {
        return Image.network(
          imagenes[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image, size: 40),
            );
          },
        );
      },
    );
  }
}
