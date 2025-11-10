import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // Import go_router para la navegación

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos los colores de la UI
    const Color backgroundColor = Color(0xFFFCF8F3); // Un beige/crema claro
    const Color primaryColor = Color(0xFF4DB6AC); // Un tono turquesa/verde
    const Color textColor = Color(0xFF333333);
    const Color secondaryTextColor = Color(0xFF5A5A5A);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 1. Ilustración superior
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
                child: Image.asset(
                  'assets/welcome.png', // <-- ¡Asegúrate que esta ruta sea correcta!
                  fit: BoxFit.cover,
                ),
              ),
              
              // 2. Sección de características
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    _FeatureTile(
                      icon: Icons.chat_bubble_outline,
                      title: "Encuentra Apoyo y Comunidad",
                      subtitle: "Conéctate con otros que entienden por lo que estás pasando.",
                      iconColor: secondaryTextColor,
                    ),
                    const SizedBox(height: 24),
                    _FeatureTile(
                      icon: Icons.lightbulb_outline, // O Icons.psychology_outlined
                      title: "Aprendizaje y Autodescubrimiento",
                      subtitle: "Obtén ideas y herramientas para mejorar tu bienestar mental.",
                      iconColor: secondaryTextColor,
                    ),
                    const SizedBox(height: 24),
                    _FeatureTile(
                      icon: Icons.shield_outlined,
                      title: "Espacio Seguro y Privado",
                      subtitle: "Tu viaje es completamente anónimo y confidencial.",
                      iconColor: secondaryTextColor,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),

              // 3. Botones de acción
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    // Botón de Registrarme
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        // Acción de GoRouter
                        context.push('/register'); // Cambia '/register' a tu ruta
                      },
                      child: const Text(
                        "Registrarme",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 12),

                    // Botón de "Ya tengo cuenta"
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: textColor,
                        minimumSize: const Size(double.infinity, 52),
                        side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        // Acción de GoRouter
                        context.push('/login'); // Cambia '/login' a tu ruta
                      },
                      child: const Text(
                        "Ya tengo cuenta",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),

              // 4. Texto inferior de confidencialidad
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 8),
                  Text(
                    "100% anónimo y confidencial",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24), // Espacio al final
            ],
          ),
        ),
      ),
    );
  }
}

// Widget reutilizable para las características
class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor = Colors.black54,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 28, color: iconColor),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF5A5A5A),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
