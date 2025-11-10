// lib/features/Feed/Presentation/Widgets/historia_widget.dart

import 'package:flutter/material.dart';
import '../../Domain/Entities/historia_entity.dart';

class HistoriaWidget extends StatelessWidget {
  final HistoriaEntity historia;
  final bool esPropia;

  const HistoriaWidget({
    super.key,
    required this.historia,
    this.esPropia = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: esPropia 
                  ? null 
                  : Border.all(
                      color: Color(int.parse(historia.color)),
                      width: 3,
                    ),
              color: esPropia ? Colors.grey[200] : null,
            ),
            child: Center(
              child: esPropia
                  ? Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6C63FF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20,
                      ),
                    )
                  : Text(
                      historia.avatar,
                      style: const TextStyle(fontSize: 32),
                    ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 64,
            child: Text(
              historia.nombre,
              style: const TextStyle(fontSize: 11),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
