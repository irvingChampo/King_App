// lib/features/auth/data/datasources/auth_remote_data_source.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/constants.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String username, String password);
  Future<UserModel> register({ required String username, required String email, required String password });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;
  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login(String username, String password) async {
    final response = await client.post(
      Uri.parse('${AppConstants.baseUrl}/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'username': username, 'password': password}),
    );
    if (response.statusCode == 200) {
      return UserModel.fromJson(json.decode(response.body));
    } else {
      final errorBody = json.decode(response.body);
      throw ServerException(errorBody['message'] ?? 'Error de autenticación');
    }
  }

  @override
  Future<UserModel> register({ required String username, required String email, required String password }) async {
    final response = await client.post(
      Uri.parse('${AppConstants.baseUrl}/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'username': username, 'email': email, 'password': password }),
    );
    if (response.statusCode == 201) {
      return UserModel.fromJson(json.decode(response.body));
    } else {
      final errorBody = json.decode(response.body);
      throw ServerException(errorBody['message'] ?? 'Error en el registro');
    }
  }
}