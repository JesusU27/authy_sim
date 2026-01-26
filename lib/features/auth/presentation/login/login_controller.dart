import 'package:authy_sim/core/network/app_bootstrap_provider.dart';
import 'package:authy_sim/core/services/session_provider.dart';
import 'package:authy_sim/core/services/type_of_user_provider.dart';
import 'package:authy_sim/features/auth/auth.dart';
import 'package:authy_sim/features/auth/domain/usecases/login_user.dart';
import 'package:authy_sim/features/auth/presentation/login/login_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginController extends Notifier<LoginState> {
  late final LoginUser loginUser;

  @override
  LoginState build() {
    loginUser = ref.read(loginUserProvider);
    return LoginState.initial();
    
  }

  Future<void> login(String email, String password) async {

    state = state.copyWith(isLoading: true, error: null);

    try {
      await loginUser(email, password);
      ref.invalidate(appBootstrapProvider);
      state = state.copyWith(isLoading: false, success: true);

    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    final session = ref.read(sessionServiceProvider);

    await session.logout();
    

    ref.invalidate(userTypeProvider);
    ref.invalidate(sessionServiceProvider);
    //ref.invalidate(homeControllerProvider);


    state = LoginState.initial();
  }
}
