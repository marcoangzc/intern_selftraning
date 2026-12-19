import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_provider.dart';
import 'models/incident.dart';

class IncidentApiService {
  IncidentApiService(this._dio);

  final Dio _dio;

  Future<Incident> report(CreateIncidentRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>('/api/v1/incidents', data: request.toJson());
    return Incident.fromJson(response.data!);
  }

  Future<List<Incident>> fetchMine() async {
    final response = await _dio.get<List<dynamic>>('/api/v1/incidents/me');
    return response.data!.map((json) => Incident.fromJson(json as Map<String, dynamic>)).toList();
  }
}

final incidentApiServiceProvider = Provider<IncidentApiService>(
  (ref) => IncidentApiService(ref.watch(dioProvider)),
);
