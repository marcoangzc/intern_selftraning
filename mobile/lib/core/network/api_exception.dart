import 'package:dio/dio.dart';

/// The only error type the UI needs to know about.
/// Repositories convert every [DioException] into this.
class ApiException implements Exception {
  ApiException(this.message, {this.statusCode, this.fieldErrors = const {}});

  final String message;
  final int? statusCode;

  /// Field name -> message, from the backend's `ApiError.fieldErrors`.
  final Map<String, String> fieldErrors;

  /// Reads the backend's ApiError JSON: {status, error, message, fieldErrors, timestamp}.
  factory ApiException.fromDio(DioException e) {
    final response = e.response;
    if (response == null) {
      return ApiException('Cannot reach the server. Is the backend running?');
    }
    final data = response.data;
    if (data is Map<String, dynamic>) {
      final fields = (data['fieldErrors'] as Map<String, dynamic>? ?? {})
          .map((key, value) => MapEntry(key, value.toString()));
      final message = fields.isNotEmpty
          ? fields.values.first
          : (data['message'] as String? ?? 'Something went wrong');
      return ApiException(message, statusCode: response.statusCode, fieldErrors: fields);
    }
    return ApiException('Unexpected error (${response.statusCode})', statusCode: response.statusCode);
  }

  @override
  String toString() => message;
}
