import 'package:application_lfarma/data/datasources/cart_remote_datasource.dart';
import 'package:application_lfarma/data/models/cart_model.dart';
import 'package:application_lfarma/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl({required this.remoteDataSource});

  @override
  Future<CartModel> getCart(String usuarioId) async {
    return await remoteDataSource.getCart(usuarioId);
  }

  @override
  Future<CartModel> addToCart(String usuarioId, String productoId, int cantidad) async {
    return await remoteDataSource.addToCart(usuarioId, productoId, cantidad);
  }

  @override
  Future<CartModel> updateCartItem(String usuarioId, String productoId, int cantidad) async {
    return await remoteDataSource.updateCartItem(usuarioId, productoId, cantidad);
  }

  @override
  Future<CartModel> removeFromCart(String usuarioId, String productoId) async {
    return await remoteDataSource.removeFromCart(usuarioId, productoId);
  }
}