import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String? baseAPI;

  static void setup() {
    if (kDebugMode) {
      baseAPI = const String.fromEnvironment('BASE_API');
    } else {
      baseAPI = dotenv.env['BASE_API'];
    }

    if (baseAPI == null || baseAPI!.isEmpty) {
      throw Exception('BASE API is missing');
    }
  }
}
