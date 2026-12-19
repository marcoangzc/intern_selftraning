import 'package:flutter/foundation.dart';

/// Where the Spring Boot API lives.
///
/// Override at run time:  flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8080
/// Default: Android emulator reaches the host PC via 10.0.2.2, everything else via localhost.
class AppConfig {
  static const _fromEnv = String.fromEnvironment('API_BASE_URL');

  static String get apiBaseUrl {
    if (_fromEnv.isNotEmpty) return _fromEnv;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    return 'http://localhost:8080';
  }
}
