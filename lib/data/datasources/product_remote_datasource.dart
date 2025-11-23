import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:application_lfarma/core/constants/api_constants.dart';
import 'package:application_lfarma/core/errors/exceptions.dart';
import 'package:application_lfarma/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      print('🌐 Conectando a: ${ApiConstants.getProducts}');
      
      final response = await client.get(
        Uri.parse(ApiConstants.getProducts),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      print('📡 Status Code: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('✅ Respuesta exitosa, productos: ${data['productos']?.length ?? 0}');
        
        if (data['success'] == true) {
          final List<dynamic> productsJson = data['productos'];
          final products = productsJson.map((json) => ProductModel.fromJson(json)).toList();
          print('🔄 Productos mapeados: ${products.length}');
          return products;
        } else {
          throw ServerException(data['error'] ?? 'Error desconocido del servidor');
        }
      } else {
        throw ServerException('Error HTTP ${response.statusCode}: ${response.body}');
      }
    } on http.ClientException catch (e) {
      print('❌ Error de conexión: $e');
      throw ServerException('No se pudo conectar con el servidor: $e');
    } on TimeoutException catch (e) {
      print('⏰ Timeout: $e');
      throw ServerException('Tiempo de espera agotado. Verifica la conexión.');
    } catch (e) {
      print('💥 Error inesperado: $e');
      throw ServerException('Error inesperado: $e');
    }
  }
}