// lib/features/Registro/Presentation/Pages/registro_paso2_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Providers/registro_provider.dart';
import '../Widgets/interes_chip.dart';
import '../Widgets/progress_indicator_widget.dart';

class RegistroPaso2Page extends StatefulWidget {
  const RegistroPaso2Page({super.key});

  @override
  State<RegistroPaso2Page> createState() => _RegistroPaso2PageState();
}

class _RegistroPaso2PageState extends State<RegistroPaso2Page> {
  final Map<String, IconData> _iconosIntereses = {
    'Deportes': Icons.sports_soccer,
    'Arte': Icons.palette,
    'Música': Icons.music_note,
    'Lectura': Icons.menu_book,
    'Tecnología': Icons.computer,
    'Naturaleza': Icons.nature,
    'Voluntariado': Icons.volunteer_activism,
    'Gaming': Icons.sports_esports,
    'Fotografía': Icons.camera_alt,
    'Cocina': Icons.restaurant,
    'Baile': Icons.emoji_people,
    'Meditación': Icons.self_improvement,
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RegistroProvider>().cargarIntereses();
    });
  }

  Future<void> _completarRegistro() async {
    final registroProvider = context.read<RegistroProvider>();

    final exito = await registroProvider.completarRegistro();

    if (exito && mounted) {
      // Marcar que el usuario completó el registro
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('has_account', true);
      
      // Mostrar mensaje de éxito y redirigir al login
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('¡Registro completado con éxito! Ahora puedes iniciar sesión.'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Esperar un poco para que se muestre el mensaje y luego redirigir
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        context.go('/login');
      }
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            registroProvider.errorMessage ?? 'Error al completar registro',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _completarRegistro,
            child: const Text(
              'Saltar',
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Consumer<RegistroProvider>(
            builder: (context, registroProvider, child) {
              final isLoading = registroProvider.status == RegistroStatus.loading;
              final interesesDisponibles = registroProvider.interesesDisponibles;
              final interesesSeleccionados = registroProvider.interesesSeleccionados;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const ProgressIndicatorWidget(
                    currentStep: 2,
                    totalSteps: 2,
                  ),
                  const SizedBox(height: 32),
                  
                  const Text(
                    'Cuéntanos tus\nintereses',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Selecciona tus temas favoritos para recibir\nrecomendaciones personalizadas.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  
                  Expanded(
                    child: interesesDisponibles.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : SingleChildScrollView(
                            child: Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children: interesesDisponibles.map((interes) {
                                final seleccionado = interesesSeleccionados
                                    .contains(interes.nombre);
                                return InteresChip(
                                  nombre: interes.nombre,
                                  icono: _iconosIntereses[interes.nombre] ??
                                      Icons.interests,
                                  seleccionado: seleccionado,
                                  onTap: () => registroProvider
                                      .toggleInteres(interes.nombre),
                                );
                              }).toList(),
                            ),
                          ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  ElevatedButton(
                    onPressed: isLoading ? null : _completarRegistro,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Completar registro',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
