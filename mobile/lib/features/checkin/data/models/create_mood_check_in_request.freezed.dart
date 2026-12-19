// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_mood_check_in_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateMoodCheckInRequest {

 int get mood;@JsonKey(includeIfNull: false) String? get note;
/// Create a copy of CreateMoodCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateMoodCheckInRequestCopyWith<CreateMoodCheckInRequest> get copyWith => _$CreateMoodCheckInRequestCopyWithImpl<CreateMoodCheckInRequest>(this as CreateMoodCheckInRequest, _$identity);

  /// Serializes this CreateMoodCheckInRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateMoodCheckInRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateMoodCheckInRequest&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateMoodCheckInRequest;
  return Object.hash(runtimeType,_this.mood,_this.note);
}

@override
String toString() {
  final _this = this as CreateMoodCheckInRequest;
  return 'CreateMoodCheckInRequest(mood: ${_this.mood}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $CreateMoodCheckInRequestCopyWith<$Res>  {
  factory $CreateMoodCheckInRequestCopyWith(CreateMoodCheckInRequest value, $Res Function(CreateMoodCheckInRequest) _then) = _$CreateMoodCheckInRequestCopyWithImpl;
@useResult
$Res call({
 int mood,@JsonKey(includeIfNull: false) String? note
});




}
/// @nodoc
class _$CreateMoodCheckInRequestCopyWithImpl<$Res>
    implements $CreateMoodCheckInRequestCopyWith<$Res> {
  _$CreateMoodCheckInRequestCopyWithImpl(this._self, this._then);

  final CreateMoodCheckInRequest _self;
  final $Res Function(CreateMoodCheckInRequest) _then;

/// Create a copy of CreateMoodCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mood = null,Object? note = freezed,}) {
  return _then(CreateMoodCheckInRequest(
mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateMoodCheckInRequest].
extension CreateMoodCheckInRequestPatterns on CreateMoodCheckInRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateMoodCheckInRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateMoodCheckInRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateMoodCheckInRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateMoodCheckInRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateMoodCheckInRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateMoodCheckInRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int mood, @JsonKey(includeIfNull: false)  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateMoodCheckInRequest() when $default != null:
return $default(_that.mood,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int mood, @JsonKey(includeIfNull: false)  String? note)  $default,) {final _that = this;
switch (_that) {
case _CreateMoodCheckInRequest():
return $default(_that.mood,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int mood, @JsonKey(includeIfNull: false)  String? note)?  $default,) {final _that = this;
switch (_that) {
case _CreateMoodCheckInRequest() when $default != null:
return $default(_that.mood,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateMoodCheckInRequest implements CreateMoodCheckInRequest {
  const _CreateMoodCheckInRequest({required this.mood, @JsonKey(includeIfNull: false) this.note});
  factory _CreateMoodCheckInRequest.fromJson(Map<String, dynamic> json) => _$CreateMoodCheckInRequestFromJson(json);

@override final  int mood;
@override@JsonKey(includeIfNull: false) final  String? note;

/// Create a copy of CreateMoodCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateMoodCheckInRequestCopyWith<_CreateMoodCheckInRequest> get copyWith => __$CreateMoodCheckInRequestCopyWithImpl<_CreateMoodCheckInRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateMoodCheckInRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateMoodCheckInRequest&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mood,note);
}

@override
String toString() {
    return 'CreateMoodCheckInRequest(mood: $mood, note: $note)';
}


}

/// @nodoc
abstract mixin class _$CreateMoodCheckInRequestCopyWith<$Res> implements $CreateMoodCheckInRequestCopyWith<$Res> {
  factory _$CreateMoodCheckInRequestCopyWith(_CreateMoodCheckInRequest value, $Res Function(_CreateMoodCheckInRequest) _then) = __$CreateMoodCheckInRequestCopyWithImpl;
@override @useResult
$Res call({
 int mood,@JsonKey(includeIfNull: false) String? note
});




}
/// @nodoc
class __$CreateMoodCheckInRequestCopyWithImpl<$Res>
    implements _$CreateMoodCheckInRequestCopyWith<$Res> {
  __$CreateMoodCheckInRequestCopyWithImpl(this._self, this._then);

  final _CreateMoodCheckInRequest _self;
  final $Res Function(_CreateMoodCheckInRequest) _then;

/// Create a copy of CreateMoodCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mood = null,Object? note = freezed,}) {
  return _then(_CreateMoodCheckInRequest(
mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
