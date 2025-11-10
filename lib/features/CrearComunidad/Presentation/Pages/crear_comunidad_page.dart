import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../providers/crear_comunidad_provider.dart';
import '../widgets/form_crear_comunidad_widget.dart';

class CrearComunidadPage extends StatefulWidget {
  const CrearComunidadPage({super.key});

  @override
  State<CrearComunidadPage> createState() => _CrearComunidadPageState();
}

class _CrearComunidadPageState extends State<CrearComunidadPage> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _picker = ImagePicker();
  File? _imagenSeleccionada;
  String _categoria = 'Arte';
  String _privacidad = 'Público';
  final List<String> _tagsSeleccionados = [];

  final List<String> _categorias = [
    'Arte',
    'Deporte',
    'Salud Mental',
    'Bienestar',
    'Educación',
    'Música',
    'Tecnología',
    'Otro',
  ];

  final List<String> _tagsDisponibles = [
    '16-25 años',
    '18-28 años',
    'Todas las edades',
    'Presencial',
    'En línea',
    'Híbrido',
  ];

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  Future<void> _seleccionarImagen() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imagenSeleccionada = File(pickedFile.path);
      });
    }
  }

  void _eliminarImagen() {
    setState(() => _imagenSeleccionada = null);
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_tagsSeleccionados.contains(tag)) {
        _tagsSeleccionados.remove(tag);
      } else {
        _tagsSeleccionados.add(tag);
      }
    });
  }

  void _crear() async {
    if (!_formKey.currentState!.validate()) return;

    if (_imagenSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Agrega una imagen para tu comunidad'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final provider = context.read<CrearComunidadProvider>();

    await provider.crearComunidad(
      nombre: _nombreController.text,
      descripcion: _descripcionController.text,
      imagen: _imagenSeleccionada!,
      categoria: _categoria,
      tags: _tagsSeleccionados,
      esPublica: _privacidad == 'Público',
    );

    if (!mounted) return;

    if (provider.state == CrearComunidadState.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('¡Comunidad creada exitosamente!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context, provider.comunidadCreada);
    } else if (provider.state == CrearComunidadState.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Error desconocido'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Crear Comunidad',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Consumer<CrearComunidadProvider>(
            builder: (context, provider, child) {
              return provider.isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Color(0xFF4DB6AC)),
                        ),
                      ),
                    )
                  : TextButton(
                      onPressed: _crear,
                      child: const Text(
                        'Crear',
                        style: TextStyle(
                          color: Color(0xFF4DB6AC),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: FormCrearComunidadWidget(
            nombreController: _nombreController,
            descripcionController: _descripcionController,
            imagenSeleccionada: _imagenSeleccionada,
            categoria: _categoria,
            tagsSeleccionados: _tagsSeleccionados,
            privacidad: _privacidad,
            categorias: _categorias,
            tagsDisponibles: _tagsDisponibles,
            onSeleccionarImagen: _seleccionarImagen,
            onEliminarImagen: _eliminarImagen,
            onCategoriaChanged: (value) => setState(() => _categoria = value),
            onToggleTag: _toggleTag,
            onPrivacidadChanged: (value) =>
                setState(() => _privacidad = value),
          ),
        ),
      ),
    );
  }
}
