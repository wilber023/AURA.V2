import 'package:flutter/material.dart';
import 'opcion_item_widget.dart';

class SeccionCardWidget extends StatelessWidget {
  final String titulo;
  final List<OpcionItem> opciones;

  const SeccionCardWidget({
    super.key,
    required this.titulo,
    required this.opciones,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 8),
          child: Text(
            titulo,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: opciones.asMap().entries.map((entry) {
              final index = entry.key;
              final opcion = entry.value;
              return OpcionItemWidget(
                opcion: opcion,
                mostrarDivider: index < opciones.length - 1,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
