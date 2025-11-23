import 'package:application_lfarma/data/datasources/auth_remote_datasource.dart';
import 'package:application_lfarma/domain/entities/user.dart';
import 'package:application_lfarma/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<User> login(String username, String password) async {
    final userModel = await remoteDataSource.login(username, password);
    return userModel.toEntity();
  }

  @override
  Future<bool> validateToken(String token) async {
    return await remoteDataSource.validateToken(token);
  }
}