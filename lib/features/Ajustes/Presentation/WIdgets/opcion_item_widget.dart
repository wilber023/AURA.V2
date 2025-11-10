import 'package:flutter/material.dart';

class OpcionItem {
  final IconData icono;
  final String titulo;
  final String? subtitulo;
  final Color color;
  final VoidCallback onTap;

  OpcionItem({
    required this.icono,
    required this.titulo,
    this.subtitulo,
    required this.color,
    required this.onTap,
  });
}

class OpcionItemWidget extends StatelessWidget {
  final OpcionItem opcion;
  final bool mostrarDivider;

  const OpcionItemWidget({
    super.key,
    required this.opcion,
    this.mostrarDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: opcion.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(opcion.icono, color: opcion.color, size: 24),
          ),
          title: Text(
            opcion.titulo,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: opcion.subtitulo != null
              ? Text(
                  opcion.subtitulo!,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                )
              : null,
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey[400],
          ),
          onTap: opcion.onTap,
        ),
        if (mostrarDivider)
          Divider(height: 1, indent: 72, color: Colors.grey[200]),
      ],
    );
  }
}
