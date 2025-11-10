// lib/features/chat/presentation/widgets/mensaje_widget.dart

import 'package:aura_movil/features/ChatAura/Domain/Entities/mensaje_entity.dart';
import 'package:flutter/material.dart'; 

class MensajeWidget extends StatelessWidget {
  final MensajeEntity mensaje;

  const MensajeWidget({super.key, required this.mensaje});

  @override
  Widget build(BuildContext context) {
    final esUsuario = mensaje.esUsuario;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: esUsuario ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!esUsuario)
            Padding(
              padding: const EdgeInsets.only(bottom: 4, left: 4),
              child: Text(
                'AURA',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          if (esUsuario)
            Padding(
              padding: const EdgeInsets.only(bottom: 4, right: 4),
              child: Text(
                'Tú',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          Row(
            mainAxisAlignment: esUsuario ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!esUsuario) ...[
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: const NetworkImage(
                    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop',
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: esUsuario 
                        ? const Color(0xFFE3F2FD)
                        : const Color(0xFFB2DFDB),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: esUsuario ? const Radius.circular(18) : const Radius.circular(4),
                      bottomRight: esUsuario ? const Radius.circular(4) : const Radius.circular(18),
                    ),
                  ),
                  child: Text(
                    mensaje.contenido,
                    style: TextStyle(
                      fontSize: 14,
                      color: esUsuario ? const Color(0xFF1565C0) : const Color(0xFF00695C),
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
