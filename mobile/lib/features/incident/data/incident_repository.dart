import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import 'incident_api_service.dart';
import 'models/incident.dart';

class IncidentRepository {
  IncidentRepository(this._api);

  final IncidentApiService _api;

  Future<Incident> report({required String title, required String description, required Severity severity}) async {
    try {
      return await _api.report(CreateIncidentRequest(title: title, description: description, severity: severity));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<Incident>> getMine() async {
    try {
      return await _api.fetchMine();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final incidentRepositoryProvider = Provider<IncidentRepository>(
  (ref) => IncidentRepository(ref.watch(incidentApiServiceProvider)),
);
