import 'package:application_lfarma/domain/entities/product.dart';

class ProductModel {
  final String id;
  final String codigo;
  final String nombre;
  final double precio;
  final double costoCompra;
  final int cantidad;
  final String descripcion;
  final String presentacion;
  final String concentracion;
  final String lote;
  final String categoria;
  final String principiosActivos;
  final DateTime fechaVencimiento;
  final String proveedorId;
  final String? imagen;

  ProductModel({
    required this.id,
    required this.codigo,
    required this.nombre,
    required this.precio,
    required this.costoCompra,
    required this.cantidad,
    required this.descripcion,
    required this.presentacion,
    required this.concentracion,
    required this.lote,
    required this.categoria,
    required this.principiosActivos,
    required this.fechaVencimiento,
    required this.proveedorId,
    this.imagen,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      codigo: json['codigo'] ?? '',
      nombre: json['nombre'] ?? '',
      precio: (json['precio'] ?? 0.0).toDouble(),
      costoCompra: (json['costoCompra'] ?? 0.0).toDouble(),
      cantidad: json['cantidad'] ?? 0,
      descripcion: json['descripcion'] ?? '',
      presentacion: json['presentacion'] ?? '',
      concentracion: json['concentracion'] ?? '',
      lote: json['lote'] ?? '',
      categoria: json['categoria'] ?? '',
      principiosActivos: json['principiosActivos'] ?? '',
      fechaVencimiento: json['fechaVencimiento'] != null 
          ? DateTime.parse(json['fechaVencimiento'])
          : DateTime.now(),
      proveedorId: json['proveedorId'] ?? '',
      imagen: json['imagen'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigo': codigo,
      'nombre': nombre,
      'precio': precio,
      'costoCompra': costoCompra,
      'cantidad': cantidad,
      'descripcion': descripcion,
      'presentacion': presentacion,
      'concentracion': concentracion,
      'lote': lote,
      'categoria': categoria,
      'principiosActivos': principiosActivos,
      'fechaVencimiento': fechaVencimiento.toIso8601String(),
      'proveedorId': proveedorId,
      'imagen': imagen,
    };
  }

  Product toEntity() {
    return Product(
      id: id,
      codigo: codigo,
      nombre: nombre,
      precio: precio,
      cantidad: cantidad,
      descripcion: descripcion,
      categoria: categoria,
      imagen: imagen,
    );
  }

  @override
  String toString() {
    return 'ProductModel(id: $id, nombre: $nombre, precio: $precio, cantidad: $cantidad)';
  }
}