// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_feed_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeFeedDto {

 String get serverTime; List<NoticeDto> get notices;
/// Create a copy of NoticeFeedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedDtoCopyWith<NoticeFeedDto> get copyWith => _$NoticeFeedDtoCopyWithImpl<NoticeFeedDto>(this as NoticeFeedDto, _$identity);

  /// Serializes this NoticeFeedDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(notices));

@override
String toString() {
  return 'NoticeFeedDto(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class $NoticeFeedDtoCopyWith<$Res>  {
  factory $NoticeFeedDtoCopyWith(NoticeFeedDto value, $Res Function(NoticeFeedDto) _then) = _$NoticeFeedDtoCopyWithImpl;
@useResult
$Res call({
 String serverTime, List<NoticeDto> notices
});




}
/// @nodoc
class _$NoticeFeedDtoCopyWithImpl<$Res>
    implements $NoticeFeedDtoCopyWith<$Res> {
  _$NoticeFeedDtoCopyWithImpl(this._self, this._then);

  final NoticeFeedDto _self;
  final $Res Function(NoticeFeedDto) _then;

/// Create a copy of NoticeFeedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_self.copyWith(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedDto].
extension NoticeFeedDtoPatterns on NoticeFeedDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String serverTime,  List<NoticeDto> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedDto() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String serverTime,  List<NoticeDto> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedDto():
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String serverTime,  List<NoticeDto> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedDto() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _NoticeFeedDto extends NoticeFeedDto {
  const _NoticeFeedDto({required this.serverTime, required final  List<NoticeDto> notices}): _notices = notices,super._();
  factory _NoticeFeedDto.fromJson(Map<String, dynamic> json) => _$NoticeFeedDtoFromJson(json);

@override final  String serverTime;
 final  List<NoticeDto> _notices;
@override List<NoticeDto> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticeFeedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedDtoCopyWith<_NoticeFeedDto> get copyWith => __$NoticeFeedDtoCopyWithImpl<_NoticeFeedDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeFeedDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other._notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));

@override
String toString() {
  return 'NoticeFeedDto(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedDtoCopyWith<$Res> implements $NoticeFeedDtoCopyWith<$Res> {
  factory _$NoticeFeedDtoCopyWith(_NoticeFeedDto value, $Res Function(_NoticeFeedDto) _then) = __$NoticeFeedDtoCopyWithImpl;
@override @useResult
$Res call({
 String serverTime, List<NoticeDto> notices
});




}
/// @nodoc
class __$NoticeFeedDtoCopyWithImpl<$Res>
    implements _$NoticeFeedDtoCopyWith<$Res> {
  __$NoticeFeedDtoCopyWithImpl(this._self, this._then);

  final _NoticeFeedDto _self;
  final $Res Function(_NoticeFeedDto) _then;

/// Create a copy of NoticeFeedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticeFeedDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}


}

// dart format on
