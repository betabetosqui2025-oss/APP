import 'package:application_lfarma/domain/entities/cart.dart';
import 'package:application_lfarma/domain/entities/product.dart';

class CartModel {
  final String id;
  final String usuarioId;
  final List<CartItemModel> items;
  final double total;
  final DateTime? fechaActualizacion;

  CartModel({
    required this.id,
    required this.usuarioId,
    required this.items,
    required this.total,
    this.fechaActualizacion,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] ?? '',
      usuarioId: _extractUsuarioId(json),
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => CartItemModel.fromJson(item))
          .toList() ?? [],
      total: (json['total'] ?? 0.0).toDouble(),
      fechaActualizacion: json['fechaActualizacion'] != null 
          ? DateTime.parse(json['fechaActualizacion'])
          : null,
    );
  }

  static String _extractUsuarioId(Map<String, dynamic> json) {
    // Manejar tanto usuario object como usuarioId string
    if (json['usuario'] is Map<String, dynamic>) {
      return json['usuario']['id'] ?? json['usuario']['username'] ?? '';
    }
    return json['usuarioId'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'usuarioId': usuarioId,
      'items': items.map((item) => item.toJson()).toList(),
      'total': total,
      if (fechaActualizacion != null)
        'fechaActualizacion': fechaActualizacion!.toIso8601String(),
    };
  }

  Cart toEntity() {
    return Cart(
      id: id,
      usuarioId: usuarioId,
      items: items.map((item) => item.toEntity()).toList(),
      total: total,
      itemCount: items.fold(0, (sum, item) => sum + item.cantidad),
    );
  }
}

class CartItemModel {
  final String productoId;
  final String nombre;
  final double precioUnitario;
  final int cantidad;
  final String? imagen;
  final int? stockDisponible;

  CartItemModel({
    required this.productoId,
    required this.nombre,
    required this.precioUnitario,
    required this.cantidad,
    this.imagen,
    this.stockDisponible,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    // Manejar producto como objeto DBRef
    final producto = json['producto'];
    String productId = '';
    String productName = '';
    double price = 0.0;
    String? image;

    if (producto is Map<String, dynamic>) {
      productId = producto['id'] ?? '';
      productName = producto['nombre'] ?? '';
      price = (producto['precio'] ?? 0.0).toDouble();
      image = producto['imagen'];
    }

    return CartItemModel(
      productoId: productId,
      nombre: productName,
      precioUnitario: (json['precioUnitario'] ?? price).toDouble(),
      cantidad: json['cantidad'] ?? 1,
      imagen: image,
      stockDisponible: json['stockDisponible'],
    );
  }

  factory CartItemModel.fromProduct(Product product, int cantidad) {
    return CartItemModel(
      productoId: product.id,
      nombre: product.nombre,
      precioUnitario: product.precio,
      cantidad: cantidad,
      imagen: product.imagen,
      stockDisponible: product.cantidad,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productoId': productoId,
      'nombre': nombre,
      'precioUnitario': precioUnitario,
      'cantidad': cantidad,
      'imagen': imagen,
      if (stockDisponible != null) 'stockDisponible': stockDisponible,
    };
  }

  CartItem toEntity() {
    return CartItem(
      productoId: productoId,
      nombre: nombre,
      precio: precioUnitario,
      cantidad: cantidad,
      imagen: imagen,
      stockDisponible: stockDisponible ?? 999, // Valor por defecto alto
      subtotal: precioUnitario * cantidad,
    );
  }
}