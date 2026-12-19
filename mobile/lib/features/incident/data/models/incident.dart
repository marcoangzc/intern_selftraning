import 'package:freezed_annotation/freezed_annotation.dart';

part 'incident.freezed.dart';
part 'incident.g.dart';

/// JSON uses SCREAMING_SNAKE_CASE ("IN_REVIEW") like the Java enums;
/// Dart uses camelCase (inReview). @JsonEnum converts between them.
@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum Severity { low, medium, high }

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum IncidentStatus { open, inReview, resolved }

/// Mirrors IncidentResponse.java.
@freezed
abstract class Incident with _$Incident {
  const factory Incident({
    required int id,
    required String employeeId,
    required String title,
    required String description,
    required Severity severity,
    required IncidentStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Incident;

  factory Incident.fromJson(Map<String, dynamic> json) => _$IncidentFromJson(json);
}

/// Body of POST /api/v1/incidents. Mirrors CreateIncidentRequest.java.
@freezed
abstract class CreateIncidentRequest with _$CreateIncidentRequest {
  const factory CreateIncidentRequest({
    required String title,
    required String description,
    required Severity severity,
  }) = _CreateIncidentRequest;

  factory CreateIncidentRequest.fromJson(Map<String, dynamic> json) => _$CreateIncidentRequestFromJson(json);
}
