// lib/features/Registro/Presentation/Widgets/interes_chip.dart
import 'package:flutter/material.dart';
class InteresChip extends StatelessWidget {
  final String nombre;
  final IconData icono;
  final bool seleccionado;
  final VoidCallback onTap;

  const InteresChip({
    super.key,
    required this.nombre,
    required this.icono,
    required this.seleccionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: seleccionado
          ? const Color(0xFF6C63FF).withOpacity(0.15)
          : Colors.white,
      borderRadius: BorderRadius.circular(25),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(25),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: seleccionado
                  ? const Color(0xFF6C63FF)
                  : Colors.grey[300]!,
              width: seleccionado ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icono,
                size: 20,
                color: seleccionado
                    ? const Color(0xFF6C63FF)
                    : Colors.black87,
              ),
              const SizedBox(width: 8),
              Text(
                nombre,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: seleccionado
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: seleccionado
                      ? const Color(0xFF6C63FF)
                      : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
