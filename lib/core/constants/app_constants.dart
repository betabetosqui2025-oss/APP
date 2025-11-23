class AppConstants {
  static const String appName = 'Alma Diaria Farmacia';
  // La URL de la API la pondremos después cuando tengas Spring Boot
  static const String apiBaseUrl = 'http://localhost:8080/api'; // Puerto típico de Spring
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Routes
  static const String homeRoute = '/';
  static const String loginRoute = '/login';
  static const String productsRoute = '/products';
  static const String profileRoute = '/profile';
  static const String cartRoute = '/cart';
}