import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'totp_notifier.dart';
import 'totp_state.dart';

final totpProvider =
    NotifierProvider.autoDispose<TotpNotifier, TotpState>(TotpNotifier.new);
