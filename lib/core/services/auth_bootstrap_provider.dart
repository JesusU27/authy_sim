import 'package:authy_sim/core/services/dio_provider.dart';
import 'package:authy_sim/core/services/session_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_bootstrap_service.dart';

final authBootstrapProvider = FutureProvider<bool>((ref) async {
  final session = ref.watch(sessionServiceProvider);
  final dio = ref.read(dioProvider);

  final bootstrap = AuthBootstrapService(session, dio);
  return await bootstrap.restoreSession();
});



