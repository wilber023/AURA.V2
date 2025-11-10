// lib/features/ConversacionAura/Presentation/providers/conversaciones_provider.dart

import 'package:flutter/material.dart';
import '../../Domain/Entities/mensaje_chat.dart';
import '../../Domain/UseCase/crear_nueva_conversacion.dart';
import '../../Domain/UseCase/eliminar_conversacion.dart';
import '../../Domain/UseCase/obtener_conversaciones.dart';

class ConversacionesProvider extends ChangeNotifier {
  final ObtenerConversaciones obtenerConversacionesUseCase;
  final EliminarConversacion eliminarConversacionUseCase;
  final CrearNuevaConversacion crearNuevaConversacionUseCase;

  ConversacionesProvider({
    required this.obtenerConversacionesUseCase,
    required this.eliminarConversacionUseCase,
    required this.crearNuevaConversacionUseCase,
  });

  Map<String, List<MensajeChat>> _conversaciones = {};
  bool _cargando = false;
  String? _error;

  Map<String, List<MensajeChat>> get conversaciones => _conversaciones;
  bool get cargando => _cargando;
  String? get error => _error;
  bool get tieneConversaciones => _conversaciones.isNotEmpty;

  Future<void> cargarConversaciones() async {
    _cargando = true;
    _error = null;
    notifyListeners();

    try {
      final result = await obtenerConversacionesUseCase();
      _conversaciones = Map<String, List<MensajeChat>>.from(result);
      _cargando = false;
      notifyListeners();
    } catch (e) {
      _error = 'Error al cargar conversaciones: $e';
      _cargando = false;
      notifyListeners();
    }
  }

  Future<void> eliminarConversacion(String conversacionId) async {
    try {
      await eliminarConversacionUseCase(conversacionId);
      await cargarConversaciones();
    } catch (e) {
      _error = 'Error al eliminar conversación: $e';
      notifyListeners();
    }
  }

  Future<String?> crearNuevaConversacion() async {
    try {
      final nuevoId = await crearNuevaConversacionUseCase();
      return nuevoId;
    } catch (e) {
      _error = 'Error al crear conversación: $e';
      notifyListeners();
      return null;
    }
  }
}
