class Product {
  final String id;
  final String codigo;
  final String nombre;
  final double precio;
  final int cantidad;
  final String descripcion;
  final String categoria;
  final String? imagen;

  Product({
    required this.id,
    required this.codigo,
    required this.nombre,
    required this.precio,
    required this.cantidad,
    required this.descripcion,
    required this.categoria,
    this.imagen,
  });

  bool get inStock => cantidad > 0;

  @override
  String toString() {
    return 'Product(id: $id, nombre: $nombre, precio: $precio, stock: $cantidad)';
  }
}