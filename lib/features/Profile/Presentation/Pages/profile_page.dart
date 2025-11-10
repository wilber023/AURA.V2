import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Providers/profile_provider.dart';
import '../Widgets/estadistica_widget.dart';
import '../Widgets/guardados_grid_widget.dart';
import '../Widgets/logros_grid_widget.dart';
import '../Widgets/posts_grid_widget.dart';
import '../Widgets/sliver_tabbar_delegate.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    final provider = context.read<ProfileProvider>();
    provider.initTabController(this);

    // --- SOLUCIÓN APLICADA ---
    // Esperamos a que el widget termine de construirse
    // para llamar al método que notifica cambios.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Ahora es seguro llamar a cargarDatos
      provider.cargarDatos();
    });
    // --- FIN DE LA SOLUCIÓN ---
  }

  @override
  Widget build(BuildContext context) {
    // Usamos 'watch' en build para reaccionar a los cambios
    final provider = context.watch<ProfileProvider>();
    final providerRead = context.read<ProfileProvider>();

    // Mostramos loading mientras carga o el tab controller es nulo
    // La variable 'cargando' ahora se actualizará de forma segura
    if (provider.cargando || provider.tabController == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // Header con gradiente
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF6DDCCF),
                    Color(0xFF8DE5D9),
                  ],
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    // Botón de ajustes
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            onPressed: () => providerRead.irAjustes(context),
                            icon: const Icon(Icons.settings, color: Colors.black87),
                          ),
                        ],
                      ),
                    ),

                    // Avatar y botón editar
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: Colors.white, width: 4),
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF8A80),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Username y bio
                    Text(
                      '@${provider.usuario?.username ?? 'usuario_positivo'}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        'Amante de la naturaleza y la fotografía 🌲 📸',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Botón Editar Perfil
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: ElevatedButton(
                        onPressed: () => providerRead.irAEditarPerfil(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF8A80),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          minimumSize: const Size(double.infinity, 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Edit profile',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),

          // Estadísticas (usando el widget extraído)
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  EstadisticaWidget(
                      numero: '${provider.posts}', label: 'Posts'),
                  EstadisticaWidget(
                      numero: '${provider.seguidores}', label: 'Seguidores'),
                  EstadisticaWidget(
                      numero: '${provider.siguiendo}', label: 'Siguiendo'),
                ],
              ),
            ),
          ),

          // Botón Diario
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: OutlinedButton.icon(
                onPressed: () => providerRead.irADiario(context),
                icon: const Icon(Icons.book_outlined),
                label: const Text('Mi Diario Personal'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6C63FF),
                  side: const BorderSide(color: Color(0xFF6C63FF)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          // Tabs (usando el widget delegate extraído)
          SliverPersistentHeader(
            pinned: true,
            delegate: SliverTabBarDelegate(
              TabBar(
                controller: provider.tabController,
                labelColor: Colors.black87,
                unselectedLabelColor: Colors.grey,
                indicatorColor: const Color(0xFFFF8A80),
                indicatorWeight: 3,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'Guardados'),
                  Tab(text: 'Logros'),
                ],
              ),
            ),
          ),

          // Contenido de tabs
          SliverFillRemaining(
            child: TabBarView(
              controller: provider.tabController,
              children: const [
                PostsGridWidget(),
                GuardadosGridWidget(),
                LogrosGridWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

