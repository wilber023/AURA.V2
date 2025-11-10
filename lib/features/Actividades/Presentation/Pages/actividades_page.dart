// lib/features/actividades/presentation/pages/actividades_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/actividades_provider.dart';
import '../widgets/actividad_card_widget.dart';
import '../widgets/filtros_bottom_sheet.dart';

class ActividadesPage extends StatefulWidget {
  const ActividadesPage({super.key});

  @override
  State<ActividadesPage> createState() => _ActividadesPageState();
}

class _ActividadesPageState extends State<ActividadesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ActividadesProvider>().loadActividades();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(),
      body: Consumer<ActividadesProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Text(
                provider.error!,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          return Column(
            children: [
              _buildCategorias(provider),
              _buildListaActividades(provider),
            ],
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      title: Row(
        children: const [
          Icon(Icons.location_on, color: Color(0xFF6C63FF), size: 20),
          SizedBox(width: 8),
          Text(
            'Actividades cerca de ti',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.tune, color: Colors.black87, size: 20),
          ),
          onPressed: _mostrarFiltros,
        ),
      ],
    );
  }

  Widget _buildCategorias(ActividadesProvider provider) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: provider.categorias.map((categoria) {
            final isSelected = categoria == provider.categoriaSeleccionada;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(categoria),
                selected: isSelected,
                onSelected: (selected) {
                  provider.cambiarCategoria(categoria);
                },
                backgroundColor: Colors.grey[200],
                selectedColor: const Color(0xFF4DB6AC),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildListaActividades(ActividadesProvider provider) {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.actividades.length,
        itemBuilder: (context, index) {
          final actividad = provider.actividades[index];
          return ActividadCardWidget(
            actividad: actividad,
            onTap: () {
              // Navegación usando go_router
              context.go('/activity-detail/${actividad.id}', extra: {
                'actividad': actividad,
              });
            },
          );
        },
      ),
    );
  }

  void _mostrarFiltros() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const FiltrosBottomSheet(),
    );
  }
}
