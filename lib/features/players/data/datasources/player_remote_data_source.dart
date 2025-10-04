

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/constants.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../auth/data/models/user_model.dart';
import '../models/player_model.dart';

abstract class PlayerRemoteDataSource {
Future<List<PlayerModel>> getPlayers();
Future<PlayerModel> createPlayer({
  required String nombre,
  required int edad,
  required String posicion,
  required String piernaAbil,
  required String equipo,
});
Future<void> deletePlayer(String id);
}

class PlayerRemoteDataSourceImpl implements PlayerRemoteDataSource {
final http.Client client;
final SharedPreferences sharedPreferences;

PlayerRemoteDataSourceImpl({required this.client, required this.sharedPreferences});

Future<Map<String, String>> _getAuthHeaders() async {
final userJson = sharedPreferences.getString(CACHED_USER_KEY);
if (userJson == null) throw CacheException();
final user = UserModel.fromJson(json.decode(userJson));
return {
'Content-Type': 'application/json',
'Authorization': 'Bearer ${user.token}',
};
}
// IMPLEMENTA EL NUEVO MÉTODO AQUÍ
@override
Future<PlayerModel> createPlayer({
  required String nombre,
  required int edad,
  required String posicion,
  required String piernaAbil,
  required String equipo,
}) async {
  final headers = await _getAuthHeaders();
  final body = json.encode({
    'nombre': nombre,
    'edad': edad,
    'posicion': posicion,
    'piernaAbil': piernaAbil,
    'equipo': equipo,
  });

  final response = await client.post(
    Uri.parse('${AppConstants.baseUrl}/players'),
    headers: headers,
    body: body,
  );

  if (response.statusCode == 201) {
    return PlayerModel.fromJson(json.decode(response.body));
  } else {
    throw ServerException('No se pudo crear el jugador');
  }
}
@override
Future<List<PlayerModel>> getPlayers() async {
final headers = await _getAuthHeaders();
final response = await client.get(
Uri.parse('${AppConstants.baseUrl}/players'),
headers: headers,
);

if (response.statusCode == 200) {
final List<dynamic> jsonList = json.decode(response.body);
return jsonList.map((json) => PlayerModel.fromJson(json)).toList();
} else {
throw ServerException('No se pudieron cargar los jugadores');
}
}

@override
Future<void> deletePlayer(String id) async {
final headers = await _getAuthHeaders();
final response = await client.delete(
Uri.parse('${AppConstants.baseUrl}/players/$id'),
headers: headers,
);
if (response.statusCode != 200) {
throw ServerException('No se pudo eliminar al jugador');
}
}
}