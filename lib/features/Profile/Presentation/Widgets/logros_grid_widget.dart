import 'package:flutter/material.dart';

class LogrosGridWidget extends StatelessWidget {
  const LogrosGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> logros = [
      {'icono': Icons.star, 'color': Colors.amber, 'titulo': 'Primera publicación'},
      {'icono': Icons.favorite, 'color': Colors.red, 'titulo': '10 me gusta'},
      {'icono': Icons.people, 'color': Colors.blue, 'titulo': '25 seguidores'},
      {'icono': Icons.emoji_events, 'color': Colors.orange, 'titulo': 'Usuario activo'},
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: logros.length,
      itemBuilder: (context, index) {
        final logro = logros[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: logro['color'].withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  logro['icono'],
                  size: 40,
                  color: logro['color'],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                logro['titulo'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
