import 'package:authy_sim/features/auth/data/auth_repository.dart';
import 'package:authy_sim/features/auth/domain/models/auth_tokens.dart';

class RegisterUser {
  final AuthRepository repository;
  RegisterUser(this.repository);

  Future<AuthTokens> call(String email, String password, String firstName, String lastName, String dateOfBirth, String gender, String phoneNumber) async {
    return await repository.register(email, password, firstName, lastName, dateOfBirth, gender, phoneNumber);
  }
}