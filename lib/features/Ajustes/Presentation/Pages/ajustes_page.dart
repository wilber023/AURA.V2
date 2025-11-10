import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aura_movil/features/CrearComunidad/Presentation/Pages/crear_comunidad_page.dart';
import 'package:aura_movil/features/Login/Presentation/Pages/login_page.dart';
import '../Providers/ajustes_provider.dart';
import '../Widgets/opcion_item_widget.dart';
import '../Widgets/seccion_card_widget.dart';
import '../Widgets/switch_card_widget.dart';

class AjustesPage extends StatefulWidget {
  const AjustesPage({super.key});

  @override
  State<AjustesPage> createState() => _AjustesPageState();
}

class _AjustesPageState extends State<AjustesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AjustesProvider>().cargarAjustes();
    });
  }

  Future<void> _cerrarSesion() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 12),
            Text('Cerrar Sesión'),
          ],
        ),
        content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );

    if (confirmar == true && mounted) {
      final provider = context.read<AjustesProvider>();
      final exito = await provider.cerrarSesion();
      
      if (exito && mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Ajustes',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Consumer<AjustesProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                
                // CUENTA
                SeccionCardWidget(
                  titulo: 'CUENTA',
                  opciones: [
                    OpcionItem(
                      icono: Icons.person_outline,
                      titulo: 'Editar perfil',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.lock_outline,
                      titulo: 'Cambiar contraseña',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.group_add,
                      titulo: 'Crear comunidad',
                      color: const Color(0xFF4DB6AC),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CrearComunidadPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                // PRIVACIDAD Y SEGURIDAD
                SeccionCardWidget(
                  titulo: 'PRIVACIDAD Y SEGURIDAD',
                  opciones: [
                    OpcionItem(
                      icono: Icons.shield_outlined,
                      titulo: 'Privacidad y datos',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.devices,
                      titulo: 'Sesiones activas',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                  ],
                ),

                // Switch de Autenticación
                SwitchCardWidget(
                  icono: Icons.verified_user_outlined,
                  titulo: 'Autenticación de dos factores',
                  subtitulo: 'Mayor seguridad para tu cuenta',
                  valor: provider.ajustes.autenticacionDosFact,
                  color: const Color(0xFFFF9800),
                  onChanged: provider.actualizarAutenticacionDosFact,
                ),

                // NOTIFICACIONES
                SeccionCardWidget(
                  titulo: 'NOTIFICACIONES',
                  opciones: [
                    OpcionItem(
                      icono: Icons.notifications_outlined,
                      titulo: 'Preferencias de notificación',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                  ],
                ),

                // Switches de Notificaciones
                SwitchCardWidget(
                  icono: Icons.campaign_outlined,
                  titulo: 'Notificaciones push',
                  subtitulo: 'Recibe alertas importantes',
                  valor: provider.ajustes.notificacionesPush,
                  color: const Color(0xFF4CAF50),
                  onChanged: provider.actualizarNotificacionesPush,
                ),

                SwitchCardWidget(
                  icono: Icons.vibration,
                  titulo: 'Sonidos y vibraciones',
                  subtitulo: 'Feedback háptico',
                  valor: provider.ajustes.sonidosVibraciones,
                  color: const Color(0xFF9C27B0),
                  onChanged: provider.actualizarSonidosVibraciones,
                ),

                // APARIENCIA
                SeccionCardWidget(
                  titulo: 'APARIENCIA',
                  opciones: [
                    OpcionItem(
                      icono: Icons.palette_outlined,
                      titulo: 'Tema',
                      subtitulo: 'Automático',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.text_fields,
                      titulo: 'Tamaño del texto',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                  ],
                ),

                // AYUDA Y SOPORTE
                SeccionCardWidget(
                  titulo: 'AYUDA Y SOPORTE',
                  opciones: [
                    OpcionItem(
                      icono: Icons.help_outline,
                      titulo: 'Centro de Ayuda',
                      color: const Color(0xFF2196F3),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.flag_outlined,
                      titulo: 'Reportar un problema',
                      color: const Color(0xFFFF5722),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.description_outlined,
                      titulo: 'Términos y condiciones',
                      color: const Color(0xFF607D8B),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.privacy_tip_outlined,
                      titulo: 'Política de privacidad',
                      color: const Color(0xFF607D8B),
                      onTap: () {},
                    ),
                  ],
                ),

                // ACERCA DE
                SeccionCardWidget(
                  titulo: 'ACERCA DE',
                  opciones: [
                    OpcionItem(
                      icono: Icons.info_outline,
                      titulo: 'Acerca de Joven Saludable',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                    OpcionItem(
                      icono: Icons.badge_outlined,
                      titulo: 'Versión',
                      subtitulo: '1.0.0',
                      color: const Color(0xFF6C63FF),
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Botón Cerrar Sesión
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.red[400]!, Colors.red[600]!],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _cerrarSesion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                        shadowColor: Colors.transparent,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.logout, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Cerrar sesión',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }
}
