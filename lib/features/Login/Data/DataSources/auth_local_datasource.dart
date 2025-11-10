// lib/features/Login/Data/Datasources/auth_local_datasource.dart

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import '../Models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> deleteUser();
  Future<void> saveCredentials(String username, String password);
  Future<Map<String, String>?> getCredentials(String username);
  Future<bool> validateCredentials(String username, String password);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;
  
  static const String _userKey = 'current_user';
  static const String _credentialsPrefix = 'credentials_';

  AuthLocalDataSourceImpl({FlutterSecureStorage? secureStorage})
      : secureStorage = secureStorage ?? const FlutterSecureStorage();

  @override
  Future<void> saveUser(UserModel user) async {
    final userJson = json.encode(user.toJson());
    await secureStorage.write(key: _userKey, value: userJson);
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final userJson = await secureStorage.read(key: _userKey);
      if (userJson == null) return null;
      
      final userMap = json.decode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> deleteUser() async {
    await secureStorage.delete(key: _userKey);
  }

  @override
  Future<void> saveCredentials(String username, String password) async {
    final credentials = {
      'username': username,
      'password': password,
      'createdAt': DateTime.now().toIso8601String(),
    };
    
    final credentialsJson = json.encode(credentials);
    await secureStorage.write(
      key: '$_credentialsPrefix$username',
      value: credentialsJson,
    );
  }

  @override
  Future<Map<String, String>?> getCredentials(String username) async {
    try {
      final credentialsJson = await secureStorage.read(
        key: '$_credentialsPrefix$username',
      );
      
      if (credentialsJson == null) return null;
      
      final credentialsMap = json.decode(credentialsJson) as Map<String, dynamic>;
      return {
        'username': credentialsMap['username'] as String,
        'password': credentialsMap['password'] as String,
      };
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> validateCredentials(String username, String password) async {
    final credentials = await getCredentials(username);
    if (credentials == null) return false;
    
    return credentials['username'] == username &&
           credentials['password'] == password;
  }
}
