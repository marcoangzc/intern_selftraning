import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_provider.dart';
import 'models/create_mood_check_in_request.dart';
import 'models/mood_check_in.dart';

/// Service layer = raw HTTP calls only. One method per backend endpoint.
/// It does not catch errors; the repository does that.
class CheckInApiService {
  CheckInApiService(this._dio);

  final Dio _dio;

  Future<MoodCheckIn> submit(CreateMoodCheckInRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>('/api/v1/checkins', data: request.toJson());
    return MoodCheckIn.fromJson(response.data!);
  }

  Future<List<MoodCheckIn>> fetchMyHistory({int days = 30}) async {
    final response = await _dio.get<List<dynamic>>(
      '/api/v1/checkins/me',
      queryParameters: {'days': days},
    );
    return response.data!.map((json) => MoodCheckIn.fromJson(json as Map<String, dynamic>)).toList();
  }
}

final checkInApiServiceProvider = Provider<CheckInApiService>(
  (ref) => CheckInApiService(ref.watch(dioProvider)),
);
