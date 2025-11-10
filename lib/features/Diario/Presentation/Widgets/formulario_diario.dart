// lib/features/Diario/Presentation/Widgets/formulario_diario.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../Domain/Entities/entrada_diario.dart';
import '../../Domain/Entities/emociones.dart';

class FormularioDiario extends StatefulWidget {
  final Function(EntradaDiario) onGuardar;

  const FormularioDiario({Key? key, required this.onGuardar}) : super(key: key);

  @override
  _FormularioDiarioState createState() => _FormularioDiarioState();
}

class _FormularioDiarioState extends State<FormularioDiario> {
  final _notasController = TextEditingController();
  String _emocionSeleccionada = 'Feliz';
  double _intensidad = 5;
  final List<String> _emociones = ['Feliz', 'Triste', 'Ansioso', 'Enojado', 'Tranquilo'];

  void _guardar() {
    if (_notasController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor escribe algunas notas.'),
          backgroundColor: Colors.red[400],
        ),
      );
      return;
    }

    final nuevaEntrada = EntradaDiario(
      id: DateTime.now().millisecondsSinceEpoch.toString() + Random().nextInt(1000).toString(),
      fecha: DateTime.now(),
      emocion: _emocionSeleccionada,
      intensidad: _intensidad.round(),
      notas: _notasController.text,
    );
    
    // Llama al callback del provider
    widget.onGuardar(nuevaEntrada);
  }

  @override
  void dispose() {
    _notasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Lógica de UI del formulario...
    // (Este es un placeholder, deberías poner tu UI de formulario aquí)
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              '¿Cómo te sientes hoy?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              DateFormat('EEEE, d MMMM yyyy', 'es').format(DateTime.now()),
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            
            // Selector de emoción
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _emociones.map((emocion) {
                final seleccionado = _emocionSeleccionada == emocion;
                return GestureDetector(
                  onTap: () => setState(() => _emocionSeleccionada = emocion),
                  child: Chip(
                    avatar: Text(Emociones.getEmoji(emocion), style: TextStyle(fontSize: 18)),
                    label: Text(emocion),
                    backgroundColor: seleccionado ? Colors.purple[100] : Colors.grey[100],
                    labelStyle: TextStyle(
                      color: seleccionado ? Colors.purple[900] : Colors.black87,
                      fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: seleccionado ? Colors.purple : Colors.grey[300]!,
                        width: 1.5,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Slider de intensidad
            Text('Intensidad: ${_intensidad.round()}/10', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            Slider(
              value: _intensidad,
              min: 0,
              max: 10,
              divisions: 10,
              label: _intensidad.round().toString(),
              activeColor: Colors.purple,
              onChanged: (value) => setState(() => _intensidad = value),
            ),
            const SizedBox(height: 16),
            
            // Campo de notas
            TextField(
              controller: _notasController,
              decoration: InputDecoration(
                hintText: 'Escribe tus notas aquí...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              maxLines: 6,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 32),
            
            // Botón de guardar
            ElevatedButton(
              onPressed: _guardar,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Guardar Entrada', style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
