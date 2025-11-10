// lib/features/Diario/Presentation/Pages/diario_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Providers/diario_provider.dart';
import '../Widgets/diario_list_item.dart';

class DiarioPage extends StatefulWidget {
  const DiarioPage({super.key});

  @override
  State<DiarioPage> createState() => _DiarioPageState();
}

class _DiarioPageState extends State<DiarioPage> {
  @override
  void initState() {
    super.initState();
    // Llama al provider para cargar los datos al iniciar
    // 'addPostFrameCallback' asegura que el context esté disponible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DiarioProvider>().cargarDiarios();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Observa los cambios en el provider
    final provider = context.watch<DiarioProvider>();
    // Obtiene una referencia para llamar a métodos
    final providerRead = context.read<DiarioProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF6C63FF),
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Diario Emocional',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF6C63FF), Color(0xFF4834DF)],
                  ),
                ),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.red[100],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.red[300]!),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.lock, size: 14, color: Colors.red),
                    SizedBox(width: 4),
                    Text(
                      'PRIVADO',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          // Contenido
          provider.cargando
              ? const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              : provider.entradas.isEmpty
                  ? SliverFillRemaining(child: _buildEmptyState(context))
                  : SliverPadding(
                      padding: const EdgeInsets.all(16),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final entrada = provider.entradas[index];
                            return DiarioListItem(entrada: entrada);
                          },
                          childCount: provider.entradas.length,
                        ),
                      ),
                    ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => providerRead.mostrarFormulario(context),
        backgroundColor: const Color(0xFF6C63FF),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Nueva entrada',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Widget para el estado vacío (extraído para más limpieza)
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.book_outlined, size: 80, color: Colors.grey[400]),
          ),
          const SizedBox(height: 24),
          const Text(
            'Tu diario está vacío',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Empieza a escribir tus emociones',
            style: TextStyle(fontSize: 15, color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => context.read<DiarioProvider>().mostrarFormulario(context),
            icon: const Icon(Icons.add),
            label: const Text('Crear primera entrada'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
