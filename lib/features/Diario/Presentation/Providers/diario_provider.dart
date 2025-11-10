// lib/features/Diario/Presentation/Providers/diario_provider.dart
import 'package:aura_movil/features/Diario/Domain/UseCase/get_entradas_usecase.dart';
import 'package:aura_movil/features/Diario/Domain/UseCase/guardar_entradas_usecase.dart';
import 'package:flutter/material.dart';
import 'package:aura_movil/features/Diario/Domain/Entities/emociones.dart';
import '../../Domain/Entities/entrada_diario.dart'; 
import '../Widgets/formulario_diario.dart'; // Importamos el formulario refactorizado
import '../Widgets/detalle_entrada_diario.dart'; // Importamos el detalle

class DiarioProvider extends ChangeNotifier {
  final GetEntradasUseCase _getEntradasUseCase;
  final GuardarEntradasUseCase _guardarEntradasUseCase;

  DiarioProvider(this._getEntradasUseCase, this._guardarEntradasUseCase);

  // --- Estado ---
  List<EntradaDiario> _entradas = [];
  bool _cargando = true;

  // --- Getters ---
  List<EntradaDiario> get entradas => _entradas;
  bool get cargando => _cargando;

  // --- Lógica de Negocio ---

  Future<void> cargarDiarios() async {
    _cargando = true;
    notifyListeners();
    _entradas = await _getEntradasUseCase.execute();
    _cargando = false;
    notifyListeners();
  }

  Future<void> agregarEntrada(EntradaDiario entrada, BuildContext context) async {
    // --- ESTA ES LA CORRECCIÓN DEL BUG ---
    // 1. Crea una NUEVA lista insertando la entrada al principio.
    //    NO uses _entradas.insert(0, entrada)
    final nuevaLista = [entrada, ..._entradas];

    // 2. Asigna la nueva lista al estado
    _entradas = nuevaLista;
    
    // 3. Notifica a la UI INMEDIATAMENTE.
    //    La UI se actualizará porque _entradas es una nueva instancia.
    notifyListeners();

    // Cierra el modal
    if (context.mounted) Navigator.pop(context);

    // 4. Guarda la nueva lista completa en el storage (en segundo plano)
    await _guardarEntradasUseCase.execute(nuevaLista);

    // 5. Muestra el SnackBar de éxito
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 12),
              Text('Entrada guardada y cifrada'),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  // --- Lógica de UI (Navegación / Modales) ---

  void mostrarFormulario(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FormularioDiario(
        // El provider se pasa a sí mismo al formulario
        onGuardar: (entrada) => agregarEntrada(entrada, context),
      ),
    );
  }

  void mostrarDetalle(BuildContext context, EntradaDiario entrada) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      // Usamos el widget de detalle extraído
      builder: (_) => DetalleEntradaDiario(entrada: entrada),
    );
  }

  // --- Métodos de Ayuda (Utils) ---
  // Movidos desde la Page para que el Provider los controle
  
  Color getColorEmocion(String emocion) {
    switch (emocion) {
      case 'Feliz': return const Color(0xFFFFC107);
      case 'Triste': return const Color(0xFF64B5F6);
      case 'Ansioso': return const Color(0xFFFF9800);
      case 'Enojado': return const Color(0xFFEF5350);
      case 'Tranquilo': return const Color(0xFF66BB6A);
      default: return Colors.grey;
    }
  }

  String getIconoEmocion(String emocion) {
    return Emociones.getEmoji(emocion);
  }
}
