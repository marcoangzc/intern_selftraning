import 'package:freezed_annotation/freezed_annotation.dart';

part 'mood_check_in.freezed.dart';
part 'mood_check_in.g.dart';

/// One check-in as returned by GET /api/v1/checkins/me.
/// Mirrors MoodCheckInResponse.java on the backend.
@freezed
abstract class MoodCheckIn with _$MoodCheckIn {
  const factory MoodCheckIn({
    required int id,
    required String employeeId,
    required int mood,
    String? note,
    required DateTime checkInDate,
    required DateTime createdAt,
  }) = _MoodCheckIn;

  factory MoodCheckIn.fromJson(Map<String, dynamic> json) => _$MoodCheckInFromJson(json);
}
