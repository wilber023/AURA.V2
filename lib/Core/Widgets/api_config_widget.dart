// lib/Core/Widgets/api_config_widget.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/Login/Presentation/Providers/auth_provider.dart';
import '../Network/api_constants.dart';

class ApiConfigWidget extends StatefulWidget {
  const ApiConfigWidget({Key? key}) : super(key: key);

  @override
  State<ApiConfigWidget> createState() => _ApiConfigWidgetState();
}

class _ApiConfigWidgetState extends State<ApiConfigWidget> {
  String _selectedEnvironment = 'dev';
  bool _isChecking = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.settings_ethernet,
                    color: Color(0xFF6C63FF),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Configuración de API',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Selector de entorno
              const Text(
                'Entorno:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedEnvironment,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'dev',
                    child: Text('Desarrollo (localhost)'),
                  ),
                  DropdownMenuItem(
                    value: 'staging',
                    child: Text('Staging'),
                  ),
                  DropdownMenuItem(
                    value: 'prod',
                    child: Text('Producción'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedEnvironment = value;
                    });
                    authProvider.setApiEnvironment(value);
                  }
                },
              ),
              
              const SizedBox(height: 16),
              
              // URL actual
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'URL Base:',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getCurrentBaseUrl(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Botón de verificación
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isChecking ? null : _checkConnection,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: _isChecking
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.wifi_find, size: 18),
                  label: Text(
                    _isChecking ? 'Verificando...' : 'Verificar Conexión',
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ),
              
              // Status de autenticación
              const SizedBox(height: 12),
              _buildAuthStatus(authProvider),
            ],
          ),
        );
      },
    );
  }

  String _getCurrentBaseUrl() {
    switch (_selectedEnvironment) {
      case 'prod':
        return ApiConstants.prodBaseUrl;
      case 'staging':
        return ApiConstants.stagingBaseUrl;
      case 'dev':
      default:
        return ApiConstants.devBaseUrl;
    }
  }

  Future<void> _checkConnection() async {
    setState(() {
      _isChecking = true;
    });

    final authProvider = context.read<AuthProvider>();
    final isConnected = await authProvider.checkApiConnection();

    if (mounted) {
      setState(() {
        _isChecking = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                isConnected ? Icons.check_circle : Icons.error,
                color: Colors.white,
              ),
              const SizedBox(width: 8),
              Text(
                isConnected
                    ? 'Conexión exitosa con la API'
                    : 'No se pudo conectar con la API',
              ),
            ],
          ),
          backgroundColor: isConnected ? Colors.green : Colors.red,
        ),
      );
    }
  }

  Widget _buildAuthStatus(AuthProvider authProvider) {
    final authStatus = authProvider.authStatus;
    final hasToken = authStatus['hasToken'] as bool;
    
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: hasToken 
            ? Colors.green.withOpacity(0.1) 
            : Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(
            hasToken ? Icons.verified_user : Icons.no_accounts,
            size: 16,
            color: hasToken ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              hasToken 
                  ? 'Autenticado' 
                  : 'Sin autenticar',
              style: TextStyle(
                fontSize: 12,
                color: hasToken ? Colors.green : Colors.orange,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
