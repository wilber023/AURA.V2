import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Providers/crear_poust_provider.dart';
import '../Widgets/tipo_post_chip.dart';

// La página asume que `CrearPoustProvider` ya fue proveído
// en el árbol de widgets (ver el archivo DI).
class CrearPoustPage extends StatefulWidget {
  const CrearPoustPage({super.key});

  @override
  State<CrearPoustPage> createState() => _CrearPoustPageState();
}

class _CrearPoustPageState extends State<CrearPoustPage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Obtenemos el controlador del provider y le añadimos un listener
    // para actualizar el contador de caracteres y el estado del botón.
    _controller = context.read<CrearPoustProvider>().contenidoController;
    _controller.addListener(_onTextChanged);
  }

  // Este método fuerza un rebuild local para actualizar
  // el contador de caracteres y el estado del botón.
  void _onTextChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    // El Provider se encarga de hacer dispose del controlador
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 'watch' para reaccionar a cambios de estado (imagen, tipo, etc.)
    final provider = context.watch<CrearPoustProvider>();
    // 'read' para llamar a métodos
    final providerRead = context.read<CrearPoustProvider>();

    // La lógica de estado ahora vive aquí, en el build,
    // reaccionando al estado del provider y del controller.
    final caracteresRestantes = 500 - _controller.text.length;
    final puedePublicar = (_controller.text.isNotEmpty ||
            provider.imagenSeleccionada != null) &&
        !provider.estaPublicando;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancelar',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                ),
              ),
            ),
            const Text(
              'Crear publicación',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: puedePublicar
                  ? () => providerRead.publicar(context)
                  : null,
              child: provider.estaPublicando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      'Publicar',
                      style: TextStyle(
                        color: puedePublicar ? Colors.black87 : Colors.grey[400],
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Selector de tipo de post (usando el widget extraído)
              Row(
                children: [
                  TipoPostChip(
                    tipo: 'Solo texto',
                    seleccionado: provider.tipoPost == 'Solo texto',
                    onTap: () => providerRead.setTipoPost('Solo texto'),
                  ),
                  const SizedBox(width: 12),
                  TipoPostChip(
                    tipo: 'Texto + imagen',
                    seleccionado: provider.tipoPost == 'Texto + imagen',
                    onTap: () => providerRead.setTipoPost('Texto + imagen'),
                  ),
                  const SizedBox(width: 12),
                  TipoPostChip(
                    tipo: 'Solo imagen',
                    seleccionado: provider.tipoPost == 'Solo imagen',
                    onTap: () => providerRead.setTipoPost('Solo imagen'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Campo de texto
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _controller, // Usamos el controlador
                      maxLines: 6,
                      maxLength: 500,
                      // El listener del initState se encarga de actualizar
                      onChanged: null,
                      decoration: InputDecoration(
                        hintText: '¿Qué quieres compartir?',
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
                        counterText: '',
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 16, bottom: 12),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '$caracteresRestantes/500',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Área para agregar imagen
              GestureDetector(
                onTap: providerRead.seleccionarImagen,
                child: Container(
                  width: double.infinity,
                  height: provider.imagenSeleccionada != null ? 300 : 220,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.grey[300]!,
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: provider.imagenSeleccionada != null
                      ? Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.file(
                                provider.imagenSeleccionada!,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: providerRead.eliminarImagen,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.6),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_photo_alternate_outlined,
                              size: 60,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Toca para agregar imagen',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 32),

              // Configuración de audiencia
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Audiencia',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          provider.audiencia == 'Público'
                              ? Icons.public
                              : provider.audiencia == 'Amigos'
                                  ? Icons.people
                                  : Icons.lock,
                          size: 18,
                          color: Colors.black87,
                        ),
                        const SizedBox(width: 8),
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: provider.audiencia,
                            icon: const Icon(Icons.arrow_drop_down, size: 20),
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            onChanged: providerRead.setAudiencia,
                            items: <String>['Público', 'Amigos', 'Solo yo']
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Compartir ubicación
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: SwitchListTile(
                  title: const Text(
                    'Compartir ubicación',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  value: provider.compartirUbicacion,
                  onChanged: providerRead.setCompartirUbicacion,
                  activeColor: const Color(0xFF6C63FF),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
