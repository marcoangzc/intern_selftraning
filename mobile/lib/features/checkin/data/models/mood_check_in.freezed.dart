// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mood_check_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MoodCheckIn {

 int get id; String get employeeId; int get mood; String? get note; DateTime get checkInDate; DateTime get createdAt;
/// Create a copy of MoodCheckIn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoodCheckInCopyWith<MoodCheckIn> get copyWith => _$MoodCheckInCopyWithImpl<MoodCheckIn>(this as MoodCheckIn, _$identity);

  /// Serializes this MoodCheckIn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MoodCheckIn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoodCheckIn&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.checkInDate, _this.checkInDate) || other.checkInDate == _this.checkInDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MoodCheckIn;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.mood,_this.note,_this.checkInDate,_this.createdAt);
}

@override
String toString() {
  final _this = this as MoodCheckIn;
  return 'MoodCheckIn(id: ${_this.id}, employeeId: ${_this.employeeId}, mood: ${_this.mood}, note: ${_this.note}, checkInDate: ${_this.checkInDate}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MoodCheckInCopyWith<$Res>  {
  factory $MoodCheckInCopyWith(MoodCheckIn value, $Res Function(MoodCheckIn) _then) = _$MoodCheckInCopyWithImpl;
@useResult
$Res call({
 int id, String employeeId, int mood, String? note, DateTime checkInDate, DateTime createdAt
});




}
/// @nodoc
class _$MoodCheckInCopyWithImpl<$Res>
    implements $MoodCheckInCopyWith<$Res> {
  _$MoodCheckInCopyWithImpl(this._self, this._then);

  final MoodCheckIn _self;
  final $Res Function(MoodCheckIn) _then;

/// Create a copy of MoodCheckIn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? mood = null,Object? note = freezed,Object? checkInDate = null,Object? createdAt = null,}) {
  return _then(MoodCheckIn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,checkInDate: null == checkInDate ? _self.checkInDate : checkInDate // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MoodCheckIn].
extension MoodCheckInPatterns on MoodCheckIn {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoodCheckIn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoodCheckIn() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoodCheckIn value)  $default,){
final _that = this;
switch (_that) {
case _MoodCheckIn():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoodCheckIn value)?  $default,){
final _that = this;
switch (_that) {
case _MoodCheckIn() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String employeeId,  int mood,  String? note,  DateTime checkInDate,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoodCheckIn() when $default != null:
return $default(_that.id,_that.employeeId,_that.mood,_that.note,_that.checkInDate,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String employeeId,  int mood,  String? note,  DateTime checkInDate,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MoodCheckIn():
return $default(_that.id,_that.employeeId,_that.mood,_that.note,_that.checkInDate,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String employeeId,  int mood,  String? note,  DateTime checkInDate,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MoodCheckIn() when $default != null:
return $default(_that.id,_that.employeeId,_that.mood,_that.note,_that.checkInDate,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MoodCheckIn implements MoodCheckIn {
  const _MoodCheckIn({required this.id, required this.employeeId, required this.mood, this.note, required this.checkInDate, required this.createdAt});
  factory _MoodCheckIn.fromJson(Map<String, dynamic> json) => _$MoodCheckInFromJson(json);

@override final  int id;
@override final  String employeeId;
@override final  int mood;
@override final  String? note;
@override final  DateTime checkInDate;
@override final  DateTime createdAt;

/// Create a copy of MoodCheckIn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoodCheckInCopyWith<_MoodCheckIn> get copyWith => __$MoodCheckInCopyWithImpl<_MoodCheckIn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoodCheckInToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoodCheckIn&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.note, note) || other.note == note)&&(identical(other.checkInDate, checkInDate) || other.checkInDate == checkInDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,mood,note,checkInDate,createdAt);
}

@override
String toString() {
    return 'MoodCheckIn(id: $id, employeeId: $employeeId, mood: $mood, note: $note, checkInDate: $checkInDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MoodCheckInCopyWith<$Res> implements $MoodCheckInCopyWith<$Res> {
  factory _$MoodCheckInCopyWith(_MoodCheckIn value, $Res Function(_MoodCheckIn) _then) = __$MoodCheckInCopyWithImpl;
@override @useResult
$Res call({
 int id, String employeeId, int mood, String? note, DateTime checkInDate, DateTime createdAt
});




}
/// @nodoc
class __$MoodCheckInCopyWithImpl<$Res>
    implements _$MoodCheckInCopyWith<$Res> {
  __$MoodCheckInCopyWithImpl(this._self, this._then);

  final _MoodCheckIn _self;
  final $Res Function(_MoodCheckIn) _then;

/// Create a copy of MoodCheckIn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? mood = null,Object? note = freezed,Object? checkInDate = null,Object? createdAt = null,}) {
  return _then(_MoodCheckIn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,checkInDate: null == checkInDate ? _self.checkInDate : checkInDate // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
