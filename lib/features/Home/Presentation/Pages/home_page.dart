import 'package:aura_movil/features/Actividades/Presentation/Pages/actividades_page.dart';
import 'package:aura_movil/features/Comunidad/Presentation/Pages/comunidad_page.dart';
import 'package:aura_movil/features/Feed/Presentation/Pages/feed_page.dart';
import 'package:aura_movil/features/Profile/Presentation/Pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';  
import '../Providers/home_provider.dart';
import '../Widgets/floating_ai_button.dart';
import '../Widgets/mini_chat_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Widget> _pages = [
    FeedPage(),
    ActividadesPage(),
    ComunidadPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: Consumer<HomeProvider>(
        builder: (context, homeProvider, _) {
          return Scaffold(
            body: Stack(
              children: [
                // Contenido principal
                IndexedStack(
                  index: homeProvider.selectedIndex,
                  children: _pages,
                ),
                
                // Botón flotante de IA (solo en Feed)
                if (homeProvider.selectedIndex == 0)
                  const FloatingAIButton(),
                
                // Mini chat expandido
                if (homeProvider.mostrarChatIA && homeProvider.selectedIndex == 0)
                  const MiniChatWidget(),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: homeProvider.selectedIndex,
              onDestinationSelected: homeProvider.cambiarPagina,
              backgroundColor: Colors.white,
              indicatorColor: const Color(0xFF6C63FF).withOpacity(0.1),
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home, color: Color(0xFF6C63FF)),
                  label: 'Inicio',
                ),
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore, color: Color(0xFF6C63FF)),
                  label: 'Explorar',
                ),
                NavigationDestination(
                  icon: Icon(Icons.people_outline),
                  selectedIcon: Icon(Icons.people, color: Color(0xFF6C63FF)),
                  label: 'Comunidad',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person, color: Color(0xFF6C63FF)),
                  label: 'Perfil',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
