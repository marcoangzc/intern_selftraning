// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_mood_check_in_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateMoodCheckInRequest _$CreateMoodCheckInRequestFromJson(
  Map<String, dynamic> json,
) => _CreateMoodCheckInRequest(
  mood: (json['mood'] as num).toInt(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$CreateMoodCheckInRequestToJson(
  _CreateMoodCheckInRequest instance,
) => <String, dynamic>{'mood': instance.mood, 'note': ?instance.note};
