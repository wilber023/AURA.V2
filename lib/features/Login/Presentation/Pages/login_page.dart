// lib/features/Login/Presentation/Pages/login_page.dart

import 'package:aura_movil/features/Login/Presentation/Providers/auth_provider.dart';
import 'package:aura_movil/features/RecuperarPassword/Presentation/Pages/recuperar_password_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Widgets/error_message_widget.dart';
import '../Widgets/custom_text_field.dart';
import '../Widgets/primary_button.dart';
import '../Widgets/app_logo.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _mostrarPassword = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _iniciarSesion() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    
    final exito = await authProvider.login(
      _usernameController.text,
      _passwordController.text,
    );

    if (exito && mounted) {
      // Marcar que el usuario tiene cuenta
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('has_account', true);
      
      context.go('/home');
    }
  }

  void _irARegistro() {
    context.go('/register');
  }

  void _mostrarRecuperacion() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecuperarPasswordPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
            child: Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                final isLoading = authProvider.status == AuthStatus.loading;
                final errorMessage = authProvider.errorMessage;

                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const AppLogo(),
                      const SizedBox(height: 50),
                      
                      if (errorMessage != null)
                        ErrorMessageWidget(
                          message: errorMessage,
                          onDismiss: authProvider.clearError,
                        ),
                      
                      CustomTextField(
                        label: 'Nombre de usuario',
                        hint: 'Tu nombre de usuario',
                        controller: _usernameController,
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Requerido' : null,
                      ),
                      const SizedBox(height: 20),
                      
                      CustomTextField(
                        label: 'Contraseña',
                        hint: 'Tu contraseña',
                        controller: _passwordController,
                        obscureText: !_mostrarPassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _mostrarPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.grey[600],
                          ),
                          onPressed: () =>
                              setState(() => _mostrarPassword = !_mostrarPassword),
                        ),
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Requerido' : null,
                      ),
                      const SizedBox(height: 16),
                      
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: _mostrarRecuperacion,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 0),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Olvidé mi contraseña',
                            style: TextStyle(
                              color: Color(0xFF6C63FF),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      PrimaryButton(
                        text: 'Iniciar sesión',
                        onPressed: _iniciarSesion,
                        isLoading: isLoading,
                      ),
                      const SizedBox(height: 24),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '¿No tienes cuenta? ',
                            style: TextStyle(color: Colors.grey[600], fontSize: 14),
                          ),
                          TextButton(
                            onPressed: _irARegistro,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Regístrate',
                              style: TextStyle(
                                color: Color(0xFF6C63FF),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
