// lib/features/detalle_actividad/presentation/widgets/info_card_widget.dart

import 'package:flutter/material.dart';

class InfoCardWidget extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String contenido;
  final Color? colorTexto;

  const InfoCardWidget({
    super.key,
    required this.icono,
    required this.titulo,
    required this.contenido,
    this.colorTexto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icono, size: 20, color: const Color(0xFF6C63FF)),
              const SizedBox(width: 8),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            contenido,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colorTexto ?? Colors.black87,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
