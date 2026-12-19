// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Incident _$IncidentFromJson(Map<String, dynamic> json) => _Incident(
  id: (json['id'] as num).toInt(),
  employeeId: json['employeeId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  severity: $enumDecode(_$SeverityEnumMap, json['severity']),
  status: $enumDecode(_$IncidentStatusEnumMap, json['status']),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$IncidentToJson(_Incident instance) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'title': instance.title,
  'description': instance.description,
  'severity': _$SeverityEnumMap[instance.severity]!,
  'status': _$IncidentStatusEnumMap[instance.status]!,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$SeverityEnumMap = {
  Severity.low: 'LOW',
  Severity.medium: 'MEDIUM',
  Severity.high: 'HIGH',
};

const _$IncidentStatusEnumMap = {
  IncidentStatus.open: 'OPEN',
  IncidentStatus.inReview: 'IN_REVIEW',
  IncidentStatus.resolved: 'RESOLVED',
};

_CreateIncidentRequest _$CreateIncidentRequestFromJson(
  Map<String, dynamic> json,
) => _CreateIncidentRequest(
  title: json['title'] as String,
  description: json['description'] as String,
  severity: $enumDecode(_$SeverityEnumMap, json['severity']),
);

Map<String, dynamic> _$CreateIncidentRequestToJson(
  _CreateIncidentRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'severity': _$SeverityEnumMap[instance.severity]!,
};
