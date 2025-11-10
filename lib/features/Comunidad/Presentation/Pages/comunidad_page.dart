import 'package:aura_movil/features/Comunidad/Presentation/Providers/comunidad_provider.dart';
import 'package:aura_movil/features/Comunidad/Presentation/Widgets/grupo_card_widget.dart';
import 'package:aura_movil/features/Comunidad/Presentation/Widgets/grupo_sugerido_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ComunidadPage extends StatefulWidget {
  const ComunidadPage({super.key});

  @override
  State<ComunidadPage> createState() => _ComunidadPageState();
}

class _ComunidadPageState extends State<ComunidadPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    
    // Cargar datos al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ComunidadProvider>().loadData();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Comunidad',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF6C63FF),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF6C63FF),
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          tabs: const [
            Tab(text: 'Mis Grupos'),
            Tab(text: 'Descubrir'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMisGrupos(),
          _buildDescubrir(),
        ],
      ),
    );
  }

  Widget _buildMisGrupos() {
    return Consumer<ComunidadProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.misGrupos.isEmpty) {
          return const Center(child: Text('No hay grupos'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: provider.misGrupos.length,
          itemBuilder: (context, index) {
            final grupo = provider.misGrupos[index];
            return GrupoCardWidget(
              grupo: grupo,
              esMiGrupo: true,
              onTap: () {
                // Navegar a detalles del grupo
              },
            );
          },
        );
      },
    );
  }

  Widget _buildDescubrir() {
    return Consumer<ComunidadProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Grupos Sugeridos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ...provider.gruposSugeridos.map((grupo) {
                return GrupoSugeridoWidget(
                  grupo: grupo,
                  onUnirse: () {
                    provider.unirseAGrupo(grupo);
                  },
                );
              }),
              const SizedBox(height: 80),
            ],
          ),
        );
      },
    );
  }
}
