import 'package:aura_movil/features/Comunidad/Data/Models/grupo_model.dart';

abstract class GrupoLocalDataSource {
  List<GrupoModel> getMisGrupos();
  List<GrupoModel> getGruposSugeridos();
}

class GrupoLocalDataSourceImpl implements GrupoLocalDataSource {
  @override
  List<GrupoModel> getMisGrupos() {
    return [
      GrupoModel(
        nombre: 'Meditación Matutina',
        miembros: 234,
        imagen: 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=200&h=200&fit=crop',
        ultimaActividad: 'Hace 2 horas',
        descripcion: 'Encuentra paz interior cada mañana',
      ),
      GrupoModel(
        nombre: 'Arte Terapia',
        miembros: 156,
        imagen: 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=200&h=200&fit=crop',
        ultimaActividad: 'Hace 1 día',
        descripcion: 'Expresa tus emociones a través del arte',
      ),
      GrupoModel(
        nombre: 'Apoyo Estudiantil',
        miembros: 89,
        imagen: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=200&h=200&fit=crop',
        ultimaActividad: 'Hace 3 días',
        descripcion: 'Juntos manejamos el estrés académico',
      ),
    ];
  }

  @override
  List<GrupoModel> getGruposSugeridos() {
    return [
      GrupoModel(
        nombre: 'Yoga para Principiantes',
        miembros: 421,
        imagen: 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=200&h=200&fit=crop',
        descripcion: 'Encuentra equilibrio y flexibilidad',
        categoria: 'Deporte',
      ),
      GrupoModel(
        nombre: 'Escritura Creativa',
        miembros: 198,
        imagen: 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=200&h=200&fit=crop',
        descripcion: 'Comparte tus historias y poemas',
        categoria: 'Arte',
      ),
      GrupoModel(
        nombre: 'Mindfulness Diario',
        miembros: 567,
        imagen: 'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?w=200&h=200&fit=crop',
        descripcion: 'Practica la atención plena cada día',
        categoria: 'Bienestar',
      ),
      GrupoModel(
        nombre: 'Running Matutino',
        miembros: 312,
        imagen: 'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=200&h=200&fit=crop',
        descripcion: 'Corre y comparte con otros jóvenes',
        categoria: 'Deporte',
      ),
    ];
  }
}
