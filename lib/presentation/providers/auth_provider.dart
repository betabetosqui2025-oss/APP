import 'package:flutter/foundation.dart';
import 'package:application_lfarma/domain/entities/user.dart';
import 'package:application_lfarma/domain/usecases/login_user.dart';
import 'package:application_lfarma/core/services/token_service.dart';
import 'package:flutter/material.dart'; 
import 'package:application_lfarma/presentation/pages/auth/login_page.dart'; 

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final LoginUser loginUser;

  AuthProvider({required this.loginUser});

  // ✅ NUEVO: Inicializar desde SharedPreferences
  Future<void> initialize() async {
    final token = await TokenService.getToken();
    final userData = await TokenService.getUserData();
    
    if (token != null && userData != null) {
      _user = User(
        token: token,
        username: userData['username'],
        role: userData['role'],
      );
      print('✅ Usuario recuperado: ${_user!.username}');
    }
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🔐 Intentando login para: $username');
      _user = await loginUser.execute(username, password);
      
      // ✅ Guardar en SharedPreferences
      await TokenService.saveUserData(_user!.token, _user!.username, _user!.role);
      
      print('✅ Login exitoso: ${_user!.username} - Rol: ${_user!.role}');
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      print('❌ Error en login: $_error');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ✅ CORREGIDO: Método logout que recibe context
  Future<void> logout(BuildContext context) async { //Undefined class 'BuildContext'. Try changing the name to the name of an existing class, or creating a class with the name 'BuildContext'.
    print('🚪 Cerrando sesión...');
    
    _isLoading = true;
    notifyListeners();

    try {
      // Limpiar datos de autenticación
      await TokenService.clearUserData();
      _user = null;
      _error = null;

      _isLoading = false;
      notifyListeners();

      print('✅ Sesión cerrada exitosamente');
      
      // ✅ SOLUCIÓN: Navegar directamente a LoginPage
      Navigator.of(context).pushAndRemoveUntil( //Undefined class 'BuildContext'. Try changing the name to the name of an existing class, or creating a class with the name 'BuildContext'.
        MaterialPageRoute(builder: (context) => const LoginPage()), //The method 'MaterialPageRoute' isn't defined for the type 'AuthProvider'. Try correcting the name to the name of an existing method, or defining a method named 'MaterialPageRoute'.
        (route) => false, // Elimina todas las rutas anteriores
      );
      
    } catch (e) {
      _isLoading = false;
      _error = 'Error al cerrar sesión: $e';
      notifyListeners();
      print('❌ Error al cerrar sesión: $e');
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  bool get isAuthenticated => _user != null && _user!.token.isNotEmpty;
}