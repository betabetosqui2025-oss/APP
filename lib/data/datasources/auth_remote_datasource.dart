import 'dart:async';
import 'dart:convert';
import 'package:application_lfarma/core/constants/api_constants.dart';
import 'package:application_lfarma/core/errors/exceptions.dart';
import 'package:application_lfarma/data/models/user_model.dart';
import 'package:http/http.dart' as http;

class AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSource({required this.client});

  Future<UserModel> login(String username, String password) async {
    try {
      // ✅ MOSTRAR CONFIGURACIÓN ACTUAL
      ApiConstants.printCurrentConfig();
      
      print('🔐 Intentando login para: $username');
      
      final response = await client.post(
        Uri.parse(ApiConstants.login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 10));

      print('📡 Status Code: ${response.statusCode}');
      print('📦 Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print('✅ Login exitoso: $responseData');
        return UserModel.fromJson(responseData);
      } else if (response.statusCode == 401) {
        throw UnauthorizedException('Credenciales incorrectas - Status 401');
      } else {
        throw ServerException('Error del servidor: ${response.statusCode} - ${response.body}');
      }
    } on http.ClientException catch (e) {
      print('❌ Error de conexión: $e');
      print('💡 Verifica que Spring Boot esté corriendo en: ${ApiConstants.baseUrl}');
      throw ServerException('No se pudo conectar con el servidor: $e');
    } on TimeoutException catch (e) {
      print('⏰ Timeout: $e');
      throw ServerException('Tiempo de espera agotado. Verifica la conexión.');
    } catch (e) {
      print('💥 Error inesperado: $e');
      throw ServerException('Error: $e');
    }
  }

  Future<bool> validateToken(String token) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConstants.validateToken),
        headers: {'Authorization': 'Bearer $token'},
      ).timeout(const Duration(seconds: 10));
      
      return response.statusCode == 200;
    } catch (e) {
      print('❌ Error validando token: $e');
      return false;
    }
  }
}