import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class EnvService {
  static String get apiBaseUrl {
    final String? url = dotenv.env['API_BASE_URL'];
    if (url == null || url.isEmpty) {
      throw Exception('API_BASE_URL not configured');
    }
    return url;
  }

  static String get phpServiceUrl {
    final String? url = dotenv.env['PHP_SERVICE_URL'];
    if (url == null || url.isEmpty) {
      throw Exception('PHP_SERVICE_URL not configured');
    }
    return url;
  }

  static Future<void> init() async {
    await dotenv.load(fileName: '.env');
  }
}
