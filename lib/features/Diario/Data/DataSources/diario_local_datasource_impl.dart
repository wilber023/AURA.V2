
import '../../Domain/Entities/entrada_diario.dart' as entity;
import '../Models/entrada_diario.dart' as model;
import 'diario_local_datasource.dart';

class DiarioLocalDatasourceImpl implements DiarioLocalDatasource {
  final List<model.EntradaDiario> _entradas = [];

  @override
  Future<List<entity.EntradaDiario>> getEntradas() async {
    // Convertir modelos a entidades
    return _entradas.map((modelo) => modelo.toEntity()).toList();
  }

  @override
  Future<void> guardarEntradas(List<entity.EntradaDiario> entradas) async {
    // Convertir entidades a modelos
    final modelos = entradas.map((entidad) => model.EntradaDiario.fromEntity(entidad)).toList();
    _entradas.clear();
    _entradas.addAll(modelos);
  }
} 
