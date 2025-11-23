import 'package:flutter/foundation.dart';
import 'package:application_lfarma/data/models/product_model.dart';
import 'package:application_lfarma/domain/entities/product.dart';
import 'package:application_lfarma/domain/repositories/product_repository.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final ProductRepository productRepository;

  ProductProvider({required this.productRepository});

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🔄 ProductProvider: Cargando productos desde API...');
      final productModels = await productRepository.getProducts();
      _products = productModels.map((model) => model.toEntity()).toList();
      print('✅ ProductProvider: Productos cargados: ${_products.length}');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      print('❌ ProductProvider: Error cargando productos: $_error');
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Buscar producto por ID
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  // Filtrar productos por categoría
  List<Product> getProductsByCategory(String category) {
    if (category == 'Todos') return _products;
    return _products.where((product) => product.categoria == category).toList();
  }

  // Buscar productos por texto
  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;
    
    final queryLower = query.toLowerCase();
    return _products.where((product) =>
      product.nombre.toLowerCase().contains(queryLower) ||
      product.categoria.toLowerCase().contains(queryLower) ||
      product.descripcion.toLowerCase().contains(queryLower) ||
      product.codigo.toLowerCase().contains(queryLower)
    ).toList();
  }

  // Obtener categorías únicas
  List<String> get categories {
    final allCategories = _products.map((p) => p.categoria).toSet().toList();
    allCategories.insert(0, 'Todos');
    return allCategories;
  }
}