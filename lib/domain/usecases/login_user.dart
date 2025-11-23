import 'package:application_lfarma/domain/entities/user.dart';
import 'package:application_lfarma/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<User> execute(String username, String password) async {
    return await repository.login(username, password);
  }
}