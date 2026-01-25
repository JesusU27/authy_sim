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
      
      //await registerUser(email, password, firstName, lastName, dateOfBirth , gender , phoneNumber);
      state = state.copyWith(isLoading: false, success: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
    
  }

}
