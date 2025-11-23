import 'package:flutter/foundation.dart';
import 'package:application_lfarma/domain/entities/cart.dart';
import 'package:application_lfarma/domain/entities/product.dart';
import 'package:application_lfarma/domain/repositories/cart_repository.dart';

class CartProvider with ChangeNotifier {
  Cart _cart = Cart(
    id: '',
    usuarioId: '',
    items: [],
    total: 0.0,
    itemCount: 0,
  );
  
  bool _isLoading = false;
  String? _error;

  Cart get cart => _cart;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasItems => _cart.isNotEmpty;
  int get itemCount => _cart.itemCount;
  double get total => _cart.total;

  final CartRepository cartRepository;

  CartProvider({required this.cartRepository});

  // Cargar carrito desde la API
  Future<void> loadCart(String usuarioId) async {
    if (_isLoading) return;
    
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🛒 Cargando carrito para usuario: $usuarioId');
      final cartModel = await cartRepository.getCart(usuarioId);
      _cart = cartModel.toEntity();
      print('✅ Carrito cargado: ${_cart.items.length} items, total: \$${_cart.total}');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      print('❌ Error cargando carrito: $_error');
      notifyListeners();
    }
  }

  // Agregar producto al carrito
  Future<void> addToCart(Product product, int cantidad) async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🛒 Agregando producto: ${product.nombre}, cantidad: $cantidad');
      
      // ✅ VERIFICAR que usuarioId no esté vacío
      if (_cart.usuarioId.isEmpty) {
        throw Exception('Usuario ID no configurado. Configura el usuario primero.');
      }
      
      print('🛒 Usuario ID: ${_cart.usuarioId}');
      final cartModel = await cartRepository.addToCart(_cart.usuarioId, product.id, cantidad);
      _cart = cartModel.toEntity();
      print('✅ Producto agregado. Total items: ${_cart.itemCount}');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      print('❌ Error agregando al carrito: $_error');
      notifyListeners();
      rethrow;
    }
  }

  // Actualizar cantidad de un producto
  Future<void> updateQuantity(String productoId, int newQuantity) async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🛒 Actualizando cantidad: $productoId, nueva cantidad: $newQuantity');
      
      // ✅ VERIFICAR que usuarioId no esté vacío
      if (_cart.usuarioId.isEmpty) {
        throw Exception('Usuario ID no configurado');
      }
      
      final cartModel = await cartRepository.updateCartItem(_cart.usuarioId, productoId, newQuantity);
      _cart = cartModel.toEntity();
      print('✅ Cantidad actualizada. Total: \$${_cart.total}');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      print('❌ Error actualizando cantidad: $_error');
      notifyListeners();
      rethrow;
    }
  }

  // Eliminar producto del carrito
  Future<void> removeFromCart(String productoId) async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🛒 Eliminando producto: $productoId');
      
      // ✅ VERIFICAR que usuarioId no esté vacío
      if (_cart.usuarioId.isEmpty) {
        throw Exception('Usuario ID no configurado');
      }
      
      final cartModel = await cartRepository.removeFromCart(_cart.usuarioId, productoId);
      _cart = cartModel.toEntity();
      print('✅ Producto eliminado. Items restantes: ${_cart.items.length}');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      print('❌ Error eliminando del carrito: $_error');
      notifyListeners();
      rethrow;
    }
  }

  // Incrementar cantidad
  Future<void> incrementQuantity(String productoId) async {
    final item = _cart.items.firstWhere((item) => item.productoId == productoId);
    if (item.canIncrease) {
      await updateQuantity(productoId, item.cantidad + 1);
    }
  }

  // Decrementar cantidad
  Future<void> decrementQuantity(String productoId) async {
    final item = _cart.items.firstWhere((item) => item.productoId == productoId);
    if (item.canDecrease) {
      await updateQuantity(productoId, item.cantidad - 1);
    } else {
      // Si la cantidad es 1, eliminar el producto
      await removeFromCart(productoId);
    }
  }

  // Verificar si un producto está en el carrito
  bool isProductInCart(String productoId) {
    return _cart.items.any((item) => item.productoId == productoId);
  }

  // Obtener cantidad de un producto en el carrito
  int getProductQuantity(String productoId) {
    try {
      return _cart.items.firstWhere((item) => item.productoId == productoId).cantidad;
    } catch (e) {
      return 0;
    }
  }

  // Limpiar errores
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Establecer usuario ID (para cuando el usuario inicia sesión)
  void setUsuarioId(String usuarioId) {
    _cart = _cart.copyWith(usuarioId: usuarioId);
    print('✅ Usuario ID configurado en CartProvider: $usuarioId');
    notifyListeners();
  }
}