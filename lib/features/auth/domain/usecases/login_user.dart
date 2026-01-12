
import 'package:authy_sim/features/auth/data/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;
  LoginUser(this.repository);

  Future<void> call(String email, String password) async {
    await repository.login(email, password);
    // devuelve AuthTokens
  }
}