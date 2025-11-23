import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ApiConstants {
  // ✅ CONFIGURACIÓN PARA NGROK - URL FIJA
  static String get baseUrl {
    return 'https://rectally-nonaffiliated-tiffani.ngrok-free.dev';
  }

  static String get apiUrl => '$baseUrl/api';
  
  // ✅ ENDPOINTS PARA PRODUCTOS
  static String get getProducts => '$baseUrl/productos/api';
  static String get getProductById => '$baseUrl/productos/api'; // + /{id}
  
  // Endpoints de Autenticación
  static String get login => '$apiUrl/auth/login';
  static String get validateToken => '$apiUrl/auth/validate-token';
  static String get currentUser => '$apiUrl/auth/me';
  
  // Endpoints específicos de tu Spring Boot
  static String get products => '$apiUrl/productos';
  static String get cart => '$apiUrl/carrito';
  static String get checkout => '$apiUrl/facturas/guardar';
  static String get userProfile => '$apiUrl/usuario-actual';
  static String get getCart => '$baseUrl/carrito/api';
  
  // Headers
  static const String contentType = 'application/json';
  static const String authorization = 'Authorization';
  
  // Timeout
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // ✅ MÉTODO PARA DEBUG ACTUALIZADO
  static void printCurrentConfig() {
    print('🌐 Configuración API:');
    print('   - Base URL: $baseUrl');
    print('   - Login URL: $login');
    print('   - Products URL: $getProducts');
    print('   - Cart URL: $getCart');
    print('   - Ngrok Status: ✅ ACTIVO');
  }
}