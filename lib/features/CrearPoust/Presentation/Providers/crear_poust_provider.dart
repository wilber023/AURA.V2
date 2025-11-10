// Imports comentados ya que no usamos API por ahora
// import 'package:aura_movil/features/CrearPoust/Domian/Entities/crear_post_params.dart';
// import 'package:aura_movil/features/CrearPoust/Domian/UseCase/crear_post_usecase.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
class CrearPoustProvider extends ChangeNotifier {
  // final CrearPostUseCase _crearPostUseCase; // Comentado ya que no usamos API

  CrearPoustProvider(/* this._crearPostUseCase */);

  // --- Estado de la UI ---
  final contenidoController = TextEditingController();
  String _tipoPost = 'Solo texto';
  String _audiencia = 'Público';
  bool _compartirUbicacion = false;
  File? _imagenSeleccionada;
  bool _estaPublicando = false;

  final _picker = ImagePicker();

  // --- Getters ---
  String get tipoPost => _tipoPost;
  String get audiencia => _audiencia;
  bool get compartirUbicacion => _compartirUbicacion;
  File? get imagenSeleccionada => _imagenSeleccionada;
  bool get estaPublicando => _estaPublicando;

  // --- Lógica de UI ---
  void setTipoPost(String tipo) {
    _tipoPost = tipo;
    if (tipo == 'Solo texto') {
      _imagenSeleccionada = null;
    }
    notifyListeners();
  }

  void setAudiencia(String? newValue) {
    if (newValue != null) {
      _audiencia = newValue;
      notifyListeners();
    }
  }

  void setCompartirUbicacion(bool value) {
    _compartirUbicacion = value;
    notifyListeners();
  }

  Future<void> seleccionarImagen() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      _imagenSeleccionada = File(pickedFile.path);
      if (_tipoPost == 'Solo texto') {
        _tipoPost = 'Texto + imagen';
      }
      notifyListeners();
    }
  }

  void eliminarImagen() {
    _imagenSeleccionada = null;
    if (_tipoPost == 'Solo imagen') {
      _tipoPost = 'Solo texto';
    }
    notifyListeners();
  }

  // --- Lógica de Negocio (Llamada al UseCase) ---
  Future<void> publicar(BuildContext context) async {
    // Mostrar alerta de API no conectada
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.wifi_off, color: Colors.orange),
            SizedBox(width: 8),
            Text('Sin conexión a API'),
          ],
        ),
        content: const Text(
          'No es posible publicar en este momento. El servidor de la API no está conectado.\n\nConecta el backend para habilitar esta funcionalidad.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
    
    // Código original comentado para cuando haya API
    /*
    _setEstaPublicando(true);

    final params = CrearPostParams(
      contenido: contenidoController.text,
      imagen: _imagenSeleccionada,
      audiencia: _audiencia,
      compartirUbicacion: _compartirUbicacion,
    );

    final resultado = await _crearPostUseCase.execute(params);

    _setEstaPublicando(false);

    if (resultado != null) {
      // Éxito: El UseCase validó y el Repo creó el Map
      Navigator.pop(context, resultado);
    } else {
      // Falla: La validación del UseCase falló
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Escribe algo o agrega una imagen'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
    */
  }

  // Método comentado ya que no se usa sin API
  // void _setEstaPublicando(bool valor) {
  //   _estaPublicando = valor;
  //   notifyListeners();
  // }

  @override
  void dispose() {
    contenidoController.dispose();
    super.dispose();
  }
}
