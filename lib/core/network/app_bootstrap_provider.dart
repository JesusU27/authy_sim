import 'package:authy_sim/core/services/auth_bootstrap_service.dart';
import 'package:authy_sim/core/services/dio_provider.dart';
import 'package:authy_sim/core/services/session_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BootstrapResult {
  final bool logged;
  final String? userType;

  BootstrapResult({required this.logged, this.userType});
}


final appBootstrapProvider = FutureProvider<BootstrapResult>((ref) async {
  final session = ref.read(sessionServiceProvider);
  final dio = ref.read(dioProvider);

  final bootstrap = AuthBootstrapService(session, dio);

  final logged = await bootstrap.restoreSession();

  if (!logged) {
    return BootstrapResult(logged: false);
  }

  final userType = await session.getUserType();
  return BootstrapResult(logged: true, userType: userType);
});
