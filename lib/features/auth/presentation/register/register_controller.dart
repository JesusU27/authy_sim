import 'package:authy_sim/core/network/api_exception.dart';
import 'package:authy_sim/core/network/app_bootstrap_provider.dart';
import 'package:authy_sim/features/auth/auth.dart';
import 'package:authy_sim/features/auth/domain/usecases/register_user.dart';
import 'package:authy_sim/features/auth/presentation/register/register_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterController extends Notifier<RegisterState> {
  late final RegisterUser registerUser;

  @override
  RegisterState build() {
    registerUser = ref.read(registerUserProvider);
    return RegisterState.initial();
  }

  String _mapError(Object e) {
    if (e is ApiException) {
      switch (e.statusCode) {
        case 400:
          return "Verifica los campos ingresados";
        case 409:
          return "El email ya está registrado";
        default:
          return "Error inesperado, intenta nuevamente";
      }
    }
    return "Error inesperado, intenta nuevamente";
  }

  Future<void> register(String email, String password, String firstName, String lastName, String dateOfBirth, String gender, String phoneNumber) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      print("Registering user with details:");
      print("Email: $email");
      print("Password: $password");
      print("First Name: $firstName");
      print("Last Name: $lastName");
      print("Date of Birth: $dateOfBirth");
      print("Gender: $gender");
      print("Phone Number: $phoneNumber");
      
      await registerUser(email, password, firstName, lastName, dateOfBirth , gender , phoneNumber);
      ref.invalidate(appBootstrapProvider);
      
      state = state.copyWith(isLoading: false, success: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _mapError(e));
    }
    
  }

}
