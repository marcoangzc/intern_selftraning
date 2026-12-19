// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_check_in.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MoodCheckIn _$MoodCheckInFromJson(Map<String, dynamic> json) => _MoodCheckIn(
  id: (json['id'] as num).toInt(),
  employeeId: json['employeeId'] as String,
  mood: (json['mood'] as num).toInt(),
  note: json['note'] as String?,
  checkInDate: DateTime.parse(json['checkInDate'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$MoodCheckInToJson(_MoodCheckIn instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'mood': instance.mood,
      'note': instance.note,
      'checkInDate': instance.checkInDate.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
