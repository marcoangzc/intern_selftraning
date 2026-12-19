import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_controller.dart';
import '../config/app_config.dart';

/// Header the backend reads to know who is calling (fake auth, see MoodCheckInController.java).
const employeeHeader = 'X-Employee-Id';

/// One configured [Dio] HTTP client shared by every API service.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 10),
      contentType: Headers.jsonContentType,
    ),
  );

  // Interceptor = code that runs on every request. Here: attach the logged-in employee id.
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final session = ref.read(authControllerProvider);
        if (session != null) {
          options.headers[employeeHeader] = session.employeeId;
        }
        handler.next(options);
      },
    ),
  );
  return dio;
});
