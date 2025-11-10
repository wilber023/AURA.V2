// lib/features/conversacion_aura/presentation/pages/conversaciones_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/conversaciones_provider.dart';
import '../widgets/conversacion_item.dart';
import '../widgets/empty_state_widget.dart';

class ConversacionesPage extends StatefulWidget {
  const ConversacionesPage({super.key});

  @override
  State<ConversacionesPage> createState() => _ConversacionesPageState();
}

class _ConversacionesPageState extends State<ConversacionesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ConversacionesProvider>().cargarConversaciones();
    });
  }

  void _nuevaConversacion() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.add_comment, color: Color(0xFF2196F3)),
            ),
            const SizedBox(width: 12),
            const Text('Nueva Conversación'),
          ],
        ),
        content: const Text(
          '¿Deseas iniciar una nueva conversación con AURA? Podrás volver a tus conversaciones anteriores en cualquier momento.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final provider = context.read<ConversacionesProvider>();
              final nuevoId = await provider.crearNuevaConversacion();
              if (nuevoId != null && mounted) {
                Navigator.pop(context, nuevoId);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2196F3),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Crear'),
          ),
        ],
      ),
    );
  }

  void _confirmarEliminar(String conversacionId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber, color: Colors.orange, size: 28),
            SizedBox(width: 12),
            Text('Eliminar Conversación'),
          ],
        ),
        content: const Text(
          '¿Estás seguro de que deseas eliminar esta conversación? Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _eliminarConversacion(conversacionId);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  Future<void> _eliminarConversacion(String conversacionId) async {
    final provider = context.read<ConversacionesProvider>();
    await provider.eliminarConversacion(conversacionId);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 12),
              Text('Conversación eliminada'),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Conversaciones',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                color: Color(0xFF2196F3),
                size: 20,
              ),
            ),
            onPressed: _nuevaConversacion,
          ),
        ],
      ),
      body: Consumer<ConversacionesProvider>(
        builder: (context, provider, child) {
          if (provider.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    provider.error!,
                    style: TextStyle(color: Colors.red[700]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => provider.cargarConversaciones(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (!provider.tieneConversaciones) {
            return EmptyStateWidget(onNuevaConversacion: _nuevaConversacion);
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.conversaciones.length,
            itemBuilder: (context, index) {
              final conversacionId = provider.conversaciones.keys.elementAt(index);
              final mensajes = provider.conversaciones[conversacionId]!;

              return ConversacionItem(
                conversacionId: conversacionId,
                mensajes: mensajes,
                onTap: () => Navigator.pop(context, conversacionId),
                onEliminar: _confirmarEliminar,
              );
            },
          );
        },
      ),
      floatingActionButton: Consumer<ConversacionesProvider>(
        builder: (context, provider, child) {
          if (!provider.tieneConversaciones) return const SizedBox();
          
          return FloatingActionButton.extended(
            onPressed: _nuevaConversacion,
            backgroundColor: const Color(0xFF2196F3),
            icon: const Icon(Icons.add_comment),
            label: const Text('Nueva'),
          );
        },
      ),
    );
  }
}
