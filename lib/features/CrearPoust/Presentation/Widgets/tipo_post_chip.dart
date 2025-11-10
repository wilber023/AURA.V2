import 'package:flutter/material.dart';

class TipoPostChip extends StatelessWidget {
  final String tipo;
  final bool seleccionado;
  final VoidCallback onTap;

  const TipoPostChip({
    Key? key,
    required this.tipo,
    required this.seleccionado,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: seleccionado ? const Color(0xFF6C63FF) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: seleccionado ? const Color(0xFF6C63FF) : Colors.grey[300]!,
            width: seleccionado ? 2 : 1,
          ),
        ),
        child: Text(
          tipo,
          style: TextStyle(
            color: seleccionado ? Colors.white : Colors.black87,
            fontSize: 14,
            fontWeight: seleccionado ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
