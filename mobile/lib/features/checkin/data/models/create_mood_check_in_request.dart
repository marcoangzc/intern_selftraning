import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_mood_check_in_request.freezed.dart';
part 'create_mood_check_in_request.g.dart';

/// Body of POST /api/v1/checkins. Mirrors CreateMoodCheckInRequest.java.
@freezed
abstract class CreateMoodCheckInRequest with _$CreateMoodCheckInRequest {
  const factory CreateMoodCheckInRequest({
    required int mood,
    @JsonKey(includeIfNull: false) String? note,
  }) = _CreateMoodCheckInRequest;

  factory CreateMoodCheckInRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateMoodCheckInRequestFromJson(json);
}
