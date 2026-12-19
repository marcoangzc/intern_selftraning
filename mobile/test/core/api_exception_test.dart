import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wellness_app/core/network/api_exception.dart';
import 'package:wellness_app/features/incident/data/models/incident.dart';

void main() {
  final request = RequestOptions(path: '/api/v1/checkins');

  test('uses the first field error for validation failures', () {
    final e = ApiException.fromDio(DioException(
      requestOptions: request,
      response: Response(requestOptions: request, statusCode: 400, data: {
        'status': 400,
        'message': 'Validation failed',
        'fieldErrors': {'mood': 'mood must be between 1 and 5'},
      }),
    ));
    expect(e.message, 'mood must be between 1 and 5');
    expect(e.statusCode, 400);
  });

  test('explains a connection error', () {
    final e = ApiException.fromDio(DioException(requestOptions: request));
    expect(e.message, contains('Cannot reach the server'));
  });

  test('Incident JSON maps IN_REVIEW to IncidentStatus.inReview', () {
    final incident = Incident.fromJson({
      'id': 1,
      'employeeId': 'emp-001',
      'title': 'Broken chair',
      'description': 'Desk 14',
      'severity': 'LOW',
      'status': 'IN_REVIEW',
      'createdAt': '2026-01-15T02:00:00Z',
      'updatedAt': '2026-01-15T02:00:00Z',
    });
    expect(incident.status, IncidentStatus.inReview);
    expect(incident.severity, Severity.low);
  });
}
