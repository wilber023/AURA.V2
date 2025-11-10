import 'package:aura_movil/features/ChatAura/Presentation/Pages/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import '../Providers/home_provider.dart';

class MiniChatWidget extends StatelessWidget {
  const MiniChatWidget({super.key});

  void _abrirChatIA(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChatPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = context.watch<HomeProvider>();
    
    return Positioned(
      right: 16,
      bottom: 180,
      child: GestureDetector(
        onTap: () => _abrirChatIA(context),
        child: Container(
          width: 260,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [ 
                  ClipOval(
                    child: Image.asset(
                      'assets/icon/Icono_Aura.png', 
                      width: 80,  
                      height: 80, 
                      fit: BoxFit.cover,
                    ),
                  ),
                  // --- FIN DE LA MODIFICACIÓN ---
                  const SizedBox(width: .030),
                  const Expanded(
                    child: Text(
                      'AURA',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6C63FF),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => homeProvider.cerrarChatIA(),
                    icon: const Icon(Icons.close, size: 20),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                '¡Hola! 👋 Soy AURA, tu compañero de bienestar. ¿En qué puedo ayudarte hoy?',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Toca para chatear →',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6C63FF),
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

