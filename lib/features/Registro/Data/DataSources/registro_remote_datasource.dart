// lib/features/Registro/Data/Datasources/registro_remote_datasource.dart

import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Models/registro_model.dart';
import '../Models/interes_model.dart';

abstract class RegistroRemoteDataSource {
  Future<bool> registrarUsuario(RegistroModel registro);
  Future<bool> completarRegistro(String username, List<String> intereses);
  Future<List<InteresModel>> obtenerIntereses();
  Future<bool> verificarUsernameDisponible(String username);
  Future<bool> verificarEmailDisponible(String email);
}

class RegistroRemoteDataSourceImpl implements RegistroRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  RegistroRemoteDataSourceImpl({
    required this.client,
    this.baseUrl = 'https://tu-api.com/api',
  });

  @override
  Future<bool> registrarUsuario(RegistroModel registro) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(registro.toJson()),
      );

      if (response.statusCode == 201) {
        return true;
      } else if (response.statusCode == 409) {
        throw Exception('Usuario ya existe');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  @override
  Future<bool> completarRegistro(String username, List<String> intereses) async {
    try {
      final response = await client.put(
        Uri.parse('$baseUrl/auth/complete-registration'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': username,
          'intereses': intereses,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  @override
  Future<List<InteresModel>> obtenerIntereses() async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/intereses'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((json) => InteresModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  @override
  Future<bool> verificarUsernameDisponible(String username) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/auth/check-username?username=$username'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        return jsonResponse['available'] as bool;
      }
      return false;
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  @override
  Future<bool> verificarEmailDisponible(String email) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/auth/check-email?email=$email'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        return jsonResponse['available'] as bool;
      }
      return false;
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
