import 'package:application_lfarma/domain/entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String username, String password);
  Future<bool> validateToken(String token);
}