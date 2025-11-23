import 'package:application_lfarma/data/models/cart_model.dart';

abstract class CartRepository {
  Future<CartModel> getCart(String usuarioId);
  Future<CartModel> addToCart(String usuarioId, String productoId, int cantidad);
  Future<CartModel> updateCartItem(String usuarioId, String productoId, int cantidad);
  Future<CartModel> removeFromCart(String usuarioId, String productoId);
}