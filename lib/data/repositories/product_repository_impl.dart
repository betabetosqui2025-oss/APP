import 'package:application_lfarma/data/datasources/product_remote_datasource.dart';
import 'package:application_lfarma/data/models/product_model.dart';
import 'package:application_lfarma/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ProductModel>> getProducts() async {
    return await remoteDataSource.getProducts();
  }
}