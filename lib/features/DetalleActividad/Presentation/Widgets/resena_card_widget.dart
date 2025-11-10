// lib/features/detalle_actividad/presentation/widgets/resena_card_widget.dart
import 'package:aura_movil/features/DetalleActividad/Domain/Entities/actividad_entity.dart';
import 'package:flutter/material.dart'; 

class ResenaCardWidget extends StatelessWidget {
  final ResenaEntity resena;

  const ResenaCardWidget({
    super.key,
    required this.resena,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey[300],
                backgroundImage: resena.avatarUrl != null 
                  ? NetworkImage(resena.avatarUrl!)
                  : null,
                child: resena.avatarUrl == null 
                  ? const Icon(Icons.person, color: Colors.grey)
                  : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      resena.nombre,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < resena.rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 16,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            resena.comentario,
            style: const TextStyle(
              fontSize: 14,
              height: 1.4,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
