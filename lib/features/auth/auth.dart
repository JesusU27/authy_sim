import 'package:authy_sim/core/services/device_provider.dart';
import 'package:authy_sim/core/services/dio_provider.dart';
import 'package:authy_sim/core/services/session_provider.dart';
import 'package:authy_sim/features/auth/data/auth_api.dart';
import 'package:authy_sim/features/auth/data/auth_repository.dart';
import 'package:authy_sim/features/auth/domain/usecases/login_user.dart';
import 'package:authy_sim/features/auth/domain/usecases/register_user.dart';
import 'package:authy_sim/features/auth/presentation/login/login_controller.dart';
import 'package:authy_sim/features/auth/presentation/login/login_state.dart';
import 'package:authy_sim/features/auth/presentation/register/register_controller.dart';
import 'package:authy_sim/features/auth/presentation/register/register_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// API
final authApiProvider = Provider<AuthApi>((ref) {
  final dio = ref.read(dioProvider);
  return AuthApi(dio);
});

// Repository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.read(authApiProvider),
    ref.read(sessionServiceProvider),
    ref.read(deviceServiceProvider),
  );
});

// UseCase
final loginUserProvider = Provider<LoginUser>((ref) {
  return LoginUser(
    ref.read(authRepositoryProvider)
  );
});


final registerUserProvider = Provider(
  (ref) => RegisterUser(ref.read(authRepositoryProvider)),
);

// Controller
final loginControllerProvider =
    NotifierProvider<LoginController, LoginState>(LoginController.new);


final registerControllerProvider = NotifierProvider<RegisterController, RegisterState>(
  () => RegisterController(),
);


