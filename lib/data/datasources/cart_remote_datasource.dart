import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:application_lfarma/core/constants/api_constants.dart';
import 'package:application_lfarma/core/errors/exceptions.dart';
import 'package:application_lfarma/data/models/cart_model.dart';

abstract class CartRemoteDataSource {
  Future<CartModel> getCart(String usuarioId);
  Future<CartModel> addToCart(String usuarioId, String productoId, int cantidad);
  Future<CartModel> updateCartItem(String usuarioId, String productoId, int cantidad);
  Future<CartModel> removeFromCart(String usuarioId, String productoId);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final http.Client client;

  CartRemoteDataSourceImpl({required this.client});

  @override
  Future<CartModel> getCart(String usuarioId) async {
    try {
      print('🛒 Obteniendo carrito para usuario: $usuarioId');
      
      final response = await client.get(
        Uri.parse('${ApiConstants.getCart}/$usuarioId'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      print('📡 Status Code: ${response.statusCode}');
      print('📡 URL: ${ApiConstants.getCart}/$usuarioId');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('✅ Carrito obtenido: ${data['items']?.length ?? 0} items');
        return CartModel.fromJson(data);
      } else {
        throw ServerException('Error al obtener carrito: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error en getCart: $e');
      throw ServerException('Error de conexión: $e');
    }
  }

  @override
  Future<CartModel> addToCart(String usuarioId, String productoId, int cantidad) async {
    try {
      print('🛒 Agregando producto al carrito: $productoId, cantidad: $cantidad');
      
      // ✅ CORREGIDO: URL correcta con parámetros query
      final url = Uri.parse('${ApiConstants.getCart}/agregar?usuarioId=$usuarioId&productoId=$productoId&cantidad=$cantidad');
      print('📡 URL: $url');
      
      final response = await client.post(
        url,
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      print('📡 Status Code: ${response.statusCode}');
      print('📡 Response Body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('✅ Producto agregado al carrito');
        return CartModel.fromJson(data);
      } else {
        throw ServerException('Error al agregar al carrito: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('❌ Error en addToCart: $e');
      throw ServerException('Error de conexión: $e');
    }
  }

  @override
  Future<CartModel> updateCartItem(String usuarioId, String productoId, int cantidad) async {
    try {
      print('🛒 Actualizando cantidad: $productoId, nueva cantidad: $cantidad');
      
      // ✅ CORREGIDO: URL correcta
      final url = Uri.parse('${ApiConstants.getCart}/actualizar?usuarioId=$usuarioId&productoId=$productoId&cantidad=$cantidad');
      print('📡 URL: $url');
      
      final response = await client.post(
        url,
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      print('📡 Status Code: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('✅ Cantidad actualizada');
        return CartModel.fromJson(data);
      } else {
        throw ServerException('Error al actualizar cantidad: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('❌ Error en updateCartItem: $e');
      throw ServerException('Error de conexión: $e');
    }
  }

  @override
  Future<CartModel> removeFromCart(String usuarioId, String productoId) async {
    try {
      print('🛒 Eliminando producto del carrito: $productoId');
      
      // ✅ CORREGIDO: URL correcta
      final url = Uri.parse('${ApiConstants.getCart}/eliminar?usuarioId=$usuarioId&productoId=$productoId');
      print('📡 URL: $url');
      
      final response = await client.delete(
        url,
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      print('📡 Status Code: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('✅ Producto eliminado del carrito');
        return CartModel.fromJson(data);
      } else {
        throw ServerException('Error al eliminar del carrito: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('❌ Error en removeFromCart: $e');
      throw ServerException('Error de conexión: $e');
    }
  }
}