// lib/features/Registro/Presentation/Pages/registro_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../Providers/registro_provider.dart';
import '../Widgets/password_strength_indicator.dart';
import '../Widgets/progress_indicator_widget.dart';
import '../Widgets/registro_text_field.dart';
import 'registro_paso2_page.dart';

class RegistroPage extends StatefulWidget {
  const RegistroPage({super.key});

  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  bool _mostrarPassword = false;
  bool _aceptaPolitica = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _continuar() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_aceptaPolitica) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes aceptar la política de privacidad'),
        ),
      );
      return;
    }

    final registroProvider = context.read<RegistroProvider>();

    final exito = await registroProvider.registrarPaso1(
      username: _usernameController.text,
      password: _passwordController.text,
      email: _emailController.text,
    );

    if (exito && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const RegistroPaso2Page(),
        ),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(registroProvider.errorMessage ?? 'Error al registrar'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.go('/login'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Consumer<RegistroProvider>(
            builder: (context, registroProvider, child) {
              final isLoading = registroProvider.status == RegistroStatus.loading;

              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const ProgressIndicatorWidget(
                      currentStep: 1,
                      totalSteps: 2,
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Crea tu perfil anónimo',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    RegistroTextField(
                      label: 'Nombre de usuario',
                      hint: 'joven_saludable',
                      controller: _usernameController,
                      suffixIcon: _usernameController.text.length >= 3
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : null,
                      onChanged: (_) => setState(() {}),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Requerido';
                        if (value.length < 3) return 'Mínimo 3 caracteres';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    RegistroTextField(
                      label: 'Contraseña',
                      hint: '••••••••••••••••',
                      controller: _passwordController,
                      obscureText: !_mostrarPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _mostrarPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () =>
                            setState(() => _mostrarPassword = !_mostrarPassword),
                      ),
                      onChanged: (value) {
                        registroProvider.evaluarPasswordStrength(value);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Requerido';
                        if (value.length < 6) return 'Mínimo 6 caracteres';
                        return null;
                      },
                    ),
                    
                    PasswordStrengthIndicator(
                      strength: registroProvider.passwordStrength,
                      color: registroProvider.getPasswordStrengthColor(),
                    ),
                    const SizedBox(height: 20),
                    
                    RegistroTextField(
                      label: 'Correo electrónico (opcional)',
                      hint: 'tu@correo.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value != null &&
                            value.isNotEmpty &&
                            !value.contains('@')) {
                          return 'Email inválido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: _aceptaPolitica,
                            onChanged: (value) =>
                                setState(() => _aceptaPolitica = value!),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            activeColor: const Color(0xFF6C63FF),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'He leído la política de privacidad.',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    ElevatedButton(
                      onPressed: isLoading ? null : _continuar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'Continuar',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
