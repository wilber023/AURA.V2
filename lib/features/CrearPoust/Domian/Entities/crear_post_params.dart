import 'dart:io';

class CrearPostParams {
  final String contenido;
  final File? imagen;
  final String audiencia;
  final bool compartirUbicacion;

  CrearPostParams({
    required this.contenido,
    this.imagen,
    required this.audiencia,
    required this.compartirUbicacion,
  });
}
