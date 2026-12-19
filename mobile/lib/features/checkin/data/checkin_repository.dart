import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import 'checkin_api_service.dart';
import 'models/create_mood_check_in_request.dart';
import 'models/mood_check_in.dart';

/// Repository layer = what the UI/providers talk to.
/// It hides HTTP details: callers get models or an [ApiException], never a DioException.
/// (Later this is also the place to add caching or offline storage.)
class CheckInRepository {
  CheckInRepository(this._api);

  final CheckInApiService _api;

  Future<MoodCheckIn> submitCheckIn({required int mood, String? note}) async {
    final trimmed = note?.trim();
    try {
      return await _api.submit(
        CreateMoodCheckInRequest(mood: mood, note: (trimmed == null || trimmed.isEmpty) ? null : trimmed),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<MoodCheckIn>> getHistory({int days = 30}) async {
    try {
      return await _api.fetchMyHistory(days: days);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final checkInRepositoryProvider = Provider<CheckInRepository>(
  (ref) => CheckInRepository(ref.watch(checkInApiServiceProvider)),
);
