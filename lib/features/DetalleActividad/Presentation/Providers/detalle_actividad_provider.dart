// lib/features/detalle_actividad/presentation/providers/detalle_actividad_provider.dart

import 'package:aura_movil/features/DetalleActividad/Domain/Entities/actividad_entity.dart' as DetalleEntity;
import 'package:aura_movil/features/DetalleActividad/Domain/UseCase/registrar_interes_usecase.dart';
import 'package:flutter/material.dart';

// TODO: Crear CancelarRegistroUseCase
class CancelarRegistroUseCase {
  Future<bool> call(String actividadId, String userId) async {
    // Implementación temporal
    return true;
  }
} 
enum DetalleActividadStatus { initial, loading, loaded, error }

class DetalleActividadProvider extends ChangeNotifier {
  final RegistrarInteresUseCase registrarInteresUseCase;
  final CancelarRegistroUseCase cancelarRegistroUseCase;

  DetalleActividadProvider({
    required this.registrarInteresUseCase,
    required this.cancelarRegistroUseCase,
  });

  DetalleActividadStatus _status = DetalleActividadStatus.initial;
  DetalleEntity.ActividadEntity? _actividad;
  bool _meInteresa = false;
  String? _errorMessage;

  DetalleActividadStatus get status => _status;
  DetalleEntity.ActividadEntity? get actividad => _actividad;
  bool get meInteresa => _meInteresa;
  String? get errorMessage => _errorMessage;

  void setActividad(DetalleEntity.ActividadEntity actividad) {
    _actividad = actividad;
    notifyListeners();
  }

  Future<void> toggleInteres(String actividadId, String userId) async {
    try {
      _status = DetalleActividadStatus.loading;
      notifyListeners();

      if (_meInteresa) {
        final success = await cancelarRegistroUseCase(actividadId, userId);
        if (success) {
          _meInteresa = false;
        }
      } else {
        final success = await registrarInteresUseCase(actividadId, userId);
        if (success) {
          _meInteresa = true;
        }
      }

      _status = DetalleActividadStatus.loaded;
      notifyListeners();
    } catch (e) {
      _status = DetalleActividadStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  void reset() {
    _status = DetalleActividadStatus.initial;
    _actividad = null;
    _meInteresa = false;
    _errorMessage = null;
    notifyListeners();
  }
}
