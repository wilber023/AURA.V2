// lib/features/actividades/presentation/widgets/filtros_bottom_sheet.dart

import 'package:flutter/material.dart';

class FiltrosBottomSheet extends StatefulWidget {
  const FiltrosBottomSheet({super.key});

  @override
  State<FiltrosBottomSheet> createState() => _FiltrosBottomSheetState();
}

class _FiltrosBottomSheetState extends State<FiltrosBottomSheet> {
  bool _soloGratis = false;
  bool _inclusivas = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Filtros',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.attach_money, color: Color(0xFF6C63FF)),
            title: const Text('Solo actividades gratuitas'),
            trailing: Switch(
              value: _soloGratis,
              onChanged: (value) {
                setState(() {
                  _soloGratis = value;
                });
              },
              activeColor: const Color(0xFF6C63FF),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.accessible, color: Color(0xFF6C63FF)),
            title: const Text('Actividades inclusivas'),
            trailing: Switch(
              value: _inclusivas,
              onChanged: (value) {
                setState(() {
                  _inclusivas = value;
                });
              },
              activeColor: const Color(0xFF6C63FF),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.location_on, color: Color(0xFF6C63FF)),
            title: const Text('Distancia máxima'),
            subtitle: const Text('Hasta 5 km'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Color(0xFF6C63FF)),
                  ),
                  child: const Text('Limpiar'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Aplicar'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
