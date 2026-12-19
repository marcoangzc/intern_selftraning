import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';

/// The logged-in user. Immutable: to "change" it, create a new one with copyWith.
@freezed
abstract class Session with _$Session {
  const factory Session({
    required String employeeId,
    required String displayName,
  }) = _Session;
}
