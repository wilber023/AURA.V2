// lib/features/detalle_actividad/presentation/pages/detalle_actividad_page.dart

import 'package:aura_movil/features/DetalleActividad/Domain/Entities/actividad_entity.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Providers/detalle_actividad_provider.dart';
import '../widgets/info_card_widget.dart';
import '../widgets/resena_card_widget.dart';

class DetalleActividadPage extends StatefulWidget {
  final ActividadEntity actividad;

  const DetalleActividadPage({super.key, required this.actividad});

  @override
  State<DetalleActividadPage> createState() => _DetalleActividadPageState();
}

class _DetalleActividadPageState extends State<DetalleActividadPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DetalleActividadProvider>().setActividad(widget.actividad);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 16),
                  _buildRating(),
                  const SizedBox(height: 24),
                  _buildDescripcion(),
                  const SizedBox(height: 24),
                  _buildInfoCards(),
                  const SizedBox(height: 24),
                  _buildResenas(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Image.network(
          widget.actividad.imagen,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image, size: 80),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.actividad.titulo,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              widget.actividad.organizacion,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Color(0xFFFFA726),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.verified,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRating() {
    return Row(
      children: [
        ...List.generate(5, (index) {
          return Icon(
            index < widget.actividad.rating.floor()
                ? Icons.star
                : Icons.star_border,
            color: Colors.amber,
            size: 20,
          );
        }),
        const SizedBox(width: 8),
        Text(
          '${widget.actividad.rating} (${widget.actividad.resenas} reseñas)',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildDescripcion() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sobre esta actividad',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.actividad.descripcion,
          style: const TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Colors.black87,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        TextButton(
          onPressed: () {
            // TODO: Mostrar descripción completa
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
          ),
          child: const Text(
            'Leer más',
            style: TextStyle(
              color: Color(0xFF6C63FF),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: InfoCardWidget(
                icono: Icons.location_on,
                titulo: 'Dirección',
                contenido: widget.actividad.direccion,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoCardWidget(
                icono: Icons.access_time,
                titulo: 'Horarios',
                contenido: widget.actividad.horarios,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: InfoCardWidget(
                icono: Icons.attach_money,
                titulo: 'Costo',
                contenido: widget.actividad.costo,
                colorTexto: Colors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoCardWidget(
                icono: Icons.people,
                titulo: 'Edad',
                contenido: widget.actividad.rangoEdad,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildResenas() {
    if (widget.actividad.listaResenas.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Lo que otros jóvenes dicen',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...widget.actividad.listaResenas.map((resena) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ResenaCardWidget(resena: resena),
          );
        }),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Consumer<DetalleActividadProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    // TODO: Compartir actividad
                  },
                  icon: const Icon(Icons.share_outlined, size: 28),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    padding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {
                    // TODO: Abrir chat
                  },
                  icon: const Icon(Icons.chat_bubble_outline, size: 28),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    padding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Obtener userId del auth
                      const userId = 'user_123';
                      provider.toggleInteres(widget.actividad.id, userId);
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            provider.meInteresa
                                ? '¡Te has registrado! Recibirás más información.'
                                : 'Registro cancelado',
                          ),
                          backgroundColor: 
                              provider.meInteresa ? Colors.green : Colors.orange,
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: provider.meInteresa
                          ? Colors.grey[400]
                          : const Color(0xFF6C63FF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      provider.meInteresa ? 'Registrado ✓' : 'Me interesa',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
