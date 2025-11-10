import 'package:flutter/material.dart';
import 'dart:io';

class FormCrearComunidadWidget extends StatelessWidget {
  final TextEditingController nombreController;
  final TextEditingController descripcionController;
  final File? imagenSeleccionada;
  final String categoria;
  final List<String> tagsSeleccionados;
  final String privacidad;
  final List<String> categorias;
  final List<String> tagsDisponibles;
  final VoidCallback onSeleccionarImagen;
  final VoidCallback onEliminarImagen;
  final Function(String) onCategoriaChanged;
  final Function(String) onToggleTag;
  final Function(String) onPrivacidadChanged;

  const FormCrearComunidadWidget({
    super.key,
    required this.nombreController,
    required this.descripcionController,
    required this.imagenSeleccionada,
    required this.categoria,
    required this.tagsSeleccionados,
    required this.privacidad,
    required this.categorias,
    required this.tagsDisponibles,
    required this.onSeleccionarImagen,
    required this.onEliminarImagen,
    required this.onCategoriaChanged,
    required this.onToggleTag,
    required this.onPrivacidadChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Imagen
        GestureDetector(
          onTap: onSeleccionarImagen,
          child: Container(
            width: double.infinity,
            height: 200,
            color: Colors.grey[300],
            child: imagenSeleccionada != null
                ? Stack(
                    children: [
                      Image.file(
                        imagenSeleccionada!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 16,
                        right: 16,
                        child: IconButton(
                          onPressed: onEliminarImagen,
                          icon: Container(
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
                      Icon(Icons.add_photo_alternate,
                          size: 60, color: Colors.grey[600]),
                      const SizedBox(height: 8),
                      Text(
                        'Agregar imagen de portada',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Nombre
              const Text(
                'Nombre de la comunidad',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: nombreController,
                decoration: InputDecoration(
                  hintText: 'Ej: Jóvenes Creativos',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Requerido' : null,
              ),
              const SizedBox(height: 20),

              // Descripción
              const Text(
                'Descripción',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: descripcionController,
                maxLines: 4,
                maxLength: 200,
                decoration: InputDecoration(
                  hintText: 'Describe de qué trata tu comunidad...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Requerido' : null,
              ),
              const SizedBox(height: 20),

              // Categoría
              const Text(
                'Categoría',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: categoria,
                    isExpanded: true,
                    onChanged: (value) => onCategoriaChanged(value!),
                    items: categorias.map((cat) {
                      return DropdownMenuItem(
                        value: cat,
                        child: Text(cat),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Tags
              const Text(
                'Etiquetas',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: tagsDisponibles.map((tag) {
                  final seleccionado = tagsSeleccionados.contains(tag);
                  return GestureDetector(
                    onTap: () => onToggleTag(tag),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: seleccionado
                            ? const Color(0xFF4DB6AC)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: seleccionado
                              ? const Color(0xFF4DB6AC)
                              : Colors.grey[300]!,
                        ),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color:
                              seleccionado ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Privacidad
              const Text(
                'Privacidad',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: const Text('Público'),
                      subtitle: const Text(
                        'Cualquiera puede unirse',
                        style: TextStyle(fontSize: 12),
                      ),
                      value: 'Público',
                      groupValue: privacidad,
                      activeColor: const Color(0xFF4DB6AC),
                      onChanged: (value) => onPrivacidadChanged(value!),
                    ),
                    const Divider(height: 1),
                    RadioListTile<String>(
                      title: const Text('Privado'),
                      subtitle: const Text(
                        'Solo por invitación',
                        style: TextStyle(fontSize: 12),
                      ),
                      value: 'Privado',
                      groupValue: privacidad,
                      activeColor: const Color(0xFF4DB6AC),
                      onChanged: (value) => onPrivacidadChanged(value!),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ],
    );
  }
}
