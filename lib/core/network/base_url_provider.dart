import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final baseUrlProvider = Provider<String>((_) {
  final url = dotenv.env['API_URL'];
  if (url == null) throw Exception("API_URL not loaded");
  return url;
});
