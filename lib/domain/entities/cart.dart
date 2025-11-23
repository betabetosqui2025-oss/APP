class Cart {
  final String id;
  final String usuarioId;
  final List<CartItem> items;
  final double total;
  final int itemCount;

  Cart({
    required this.id,
    required this.usuarioId,
    required this.items,
    required this.total,
    required this.itemCount,
  });

  bool get isEmpty => items.isEmpty;
  bool get isNotEmpty => items.isNotEmpty;

  Cart copyWith({
    String? id,
    String? usuarioId,
    List<CartItem>? items,
    double? total,
    int? itemCount,
  }) {
    return Cart(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      items: items ?? this.items,
      total: total ?? this.total,
      itemCount: itemCount ?? this.itemCount,
    );
  }
}

class CartItem {
  final String productoId;
  final String nombre;
  final double precio;
  final int cantidad;
  final String? imagen;
  final int stockDisponible;
  final double subtotal;

  CartItem({
    required this.productoId,
    required this.nombre,
    required this.precio,
    required this.cantidad,
    this.imagen,
    required this.stockDisponible,
    required this.subtotal,
  });

  bool get canIncrease => cantidad < stockDisponible;
  bool get canDecrease => cantidad > 1;

  CartItem copyWith({
    int? cantidad,
  }) {
    return CartItem(
      productoId: productoId,
      nombre: nombre,
      precio: precio,
      cantidad: cantidad ?? this.cantidad,
      imagen: imagen,
      stockDisponible: stockDisponible,
      subtotal: precio * (cantidad ?? this.cantidad),
    );
  }
}