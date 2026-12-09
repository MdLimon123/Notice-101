// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeActionFailure {

 NoticeActionKind get kind; int get seq; String? get id;/// For [NoticeActionKind.markOne]: true = was marking read.
 bool get toRead;
/// Create a copy of NoticeActionFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeActionFailureCopyWith<NoticeActionFailure> get copyWith => _$NoticeActionFailureCopyWithImpl<NoticeActionFailure>(this as NoticeActionFailure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeActionFailure&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.id, id) || other.id == id)&&(identical(other.toRead, toRead) || other.toRead == toRead));
}


@override
int get hashCode => Object.hash(runtimeType,kind,seq,id,toRead);

@override
String toString() {
  return 'NoticeActionFailure(kind: $kind, seq: $seq, id: $id, toRead: $toRead)';
}


}

/// @nodoc
abstract mixin class $NoticeActionFailureCopyWith<$Res>  {
  factory $NoticeActionFailureCopyWith(NoticeActionFailure value, $Res Function(NoticeActionFailure) _then) = _$NoticeActionFailureCopyWithImpl;
@useResult
$Res call({
 NoticeActionKind kind, int seq, String? id, bool toRead
});




}
/// @nodoc
class _$NoticeActionFailureCopyWithImpl<$Res>
    implements $NoticeActionFailureCopyWith<$Res> {
  _$NoticeActionFailureCopyWithImpl(this._self, this._then);

  final NoticeActionFailure _self;
  final $Res Function(NoticeActionFailure) _then;

/// Create a copy of NoticeActionFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? seq = null,Object? id = freezed,Object? toRead = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeActionKind,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,toRead: null == toRead ? _self.toRead : toRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeActionFailure].
extension NoticeActionFailurePatterns on NoticeActionFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeActionFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeActionFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeActionFailure value)  $default,){
final _that = this;
switch (_that) {
case _NoticeActionFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeActionFailure value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeActionFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticeActionKind kind,  int seq,  String? id,  bool toRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeActionFailure() when $default != null:
return $default(_that.kind,_that.seq,_that.id,_that.toRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticeActionKind kind,  int seq,  String? id,  bool toRead)  $default,) {final _that = this;
switch (_that) {
case _NoticeActionFailure():
return $default(_that.kind,_that.seq,_that.id,_that.toRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticeActionKind kind,  int seq,  String? id,  bool toRead)?  $default,) {final _that = this;
switch (_that) {
case _NoticeActionFailure() when $default != null:
return $default(_that.kind,_that.seq,_that.id,_that.toRead);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeActionFailure implements NoticeActionFailure {
  const _NoticeActionFailure({required this.kind, required this.seq, this.id, this.toRead = true});
  

@override final  NoticeActionKind kind;
@override final  int seq;
@override final  String? id;
/// For [NoticeActionKind.markOne]: true = was marking read.
@override@JsonKey() final  bool toRead;

/// Create a copy of NoticeActionFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeActionFailureCopyWith<_NoticeActionFailure> get copyWith => __$NoticeActionFailureCopyWithImpl<_NoticeActionFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeActionFailure&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.id, id) || other.id == id)&&(identical(other.toRead, toRead) || other.toRead == toRead));
}


@override
int get hashCode => Object.hash(runtimeType,kind,seq,id,toRead);

@override
String toString() {
  return 'NoticeActionFailure(kind: $kind, seq: $seq, id: $id, toRead: $toRead)';
}


}

/// @nodoc
abstract mixin class _$NoticeActionFailureCopyWith<$Res> implements $NoticeActionFailureCopyWith<$Res> {
  factory _$NoticeActionFailureCopyWith(_NoticeActionFailure value, $Res Function(_NoticeActionFailure) _then) = __$NoticeActionFailureCopyWithImpl;
@override @useResult
$Res call({
 NoticeActionKind kind, int seq, String? id, bool toRead
});




}
/// @nodoc
class __$NoticeActionFailureCopyWithImpl<$Res>
    implements _$NoticeActionFailureCopyWith<$Res> {
  __$NoticeActionFailureCopyWithImpl(this._self, this._then);

  final _NoticeActionFailure _self;
  final $Res Function(_NoticeActionFailure) _then;

/// Create a copy of NoticeActionFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? seq = null,Object? id = freezed,Object? toRead = null,}) {
  return _then(_NoticeActionFailure(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeActionKind,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,toRead: null == toRead ? _self.toRead : toRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticeListState {

 List<Notice> get notices; DateTime get serverTime; NoticeFilter get filter; String? get expandedId; Set<String> get pendingIds; Set<String> get justRead; bool get markingAll; NoticeActionFailure? get failure;
/// Create a copy of NoticeListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeListStateCopyWith<NoticeListState> get copyWith => _$NoticeListStateCopyWithImpl<NoticeListState>(this as NoticeListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeListState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other.pendingIds, pendingIds)&&const DeepCollectionEquality().equals(other.justRead, justRead)&&(identical(other.markingAll, markingAll) || other.markingAll == markingAll)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),serverTime,filter,expandedId,const DeepCollectionEquality().hash(pendingIds),const DeepCollectionEquality().hash(justRead),markingAll,failure);

@override
String toString() {
  return 'NoticeListState(notices: $notices, serverTime: $serverTime, filter: $filter, expandedId: $expandedId, pendingIds: $pendingIds, justRead: $justRead, markingAll: $markingAll, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $NoticeListStateCopyWith<$Res>  {
  factory $NoticeListStateCopyWith(NoticeListState value, $Res Function(NoticeListState) _then) = _$NoticeListStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, DateTime serverTime, NoticeFilter filter, String? expandedId, Set<String> pendingIds, Set<String> justRead, bool markingAll, NoticeActionFailure? failure
});


$NoticeActionFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$NoticeListStateCopyWithImpl<$Res>
    implements $NoticeListStateCopyWith<$Res> {
  _$NoticeListStateCopyWithImpl(this._self, this._then);

  final NoticeListState _self;
  final $Res Function(NoticeListState) _then;

/// Create a copy of NoticeListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? serverTime = null,Object? filter = null,Object? expandedId = freezed,Object? pendingIds = null,Object? justRead = null,Object? markingAll = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,justRead: null == justRead ? _self.justRead : justRead // ignore: cast_nullable_to_non_nullable
as Set<String>,markingAll: null == markingAll ? _self.markingAll : markingAll // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeActionFailure?,
  ));
}
/// Create a copy of NoticeListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeActionFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $NoticeActionFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeListState].
extension NoticeListStatePatterns on NoticeListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeListState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeListState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  DateTime serverTime,  NoticeFilter filter,  String? expandedId,  Set<String> pendingIds,  Set<String> justRead,  bool markingAll,  NoticeActionFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeListState() when $default != null:
return $default(_that.notices,_that.serverTime,_that.filter,_that.expandedId,_that.pendingIds,_that.justRead,_that.markingAll,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  DateTime serverTime,  NoticeFilter filter,  String? expandedId,  Set<String> pendingIds,  Set<String> justRead,  bool markingAll,  NoticeActionFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _NoticeListState():
return $default(_that.notices,_that.serverTime,_that.filter,_that.expandedId,_that.pendingIds,_that.justRead,_that.markingAll,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  DateTime serverTime,  NoticeFilter filter,  String? expandedId,  Set<String> pendingIds,  Set<String> justRead,  bool markingAll,  NoticeActionFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _NoticeListState() when $default != null:
return $default(_that.notices,_that.serverTime,_that.filter,_that.expandedId,_that.pendingIds,_that.justRead,_that.markingAll,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeListState extends NoticeListState {
  const _NoticeListState({required final  List<Notice> notices, required this.serverTime, this.filter = NoticeFilter.all, this.expandedId, final  Set<String> pendingIds = const <String>{}, final  Set<String> justRead = const <String>{}, this.markingAll = false, this.failure}): _notices = notices,_pendingIds = pendingIds,_justRead = justRead,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override final  DateTime serverTime;
@override@JsonKey() final  NoticeFilter filter;
@override final  String? expandedId;
 final  Set<String> _pendingIds;
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

 final  Set<String> _justRead;
@override@JsonKey() Set<String> get justRead {
  if (_justRead is EqualUnmodifiableSetView) return _justRead;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_justRead);
}

@override@JsonKey() final  bool markingAll;
@override final  NoticeActionFailure? failure;

/// Create a copy of NoticeListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeListStateCopyWith<_NoticeListState> get copyWith => __$NoticeListStateCopyWithImpl<_NoticeListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeListState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other._pendingIds, _pendingIds)&&const DeepCollectionEquality().equals(other._justRead, _justRead)&&(identical(other.markingAll, markingAll) || other.markingAll == markingAll)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),serverTime,filter,expandedId,const DeepCollectionEquality().hash(_pendingIds),const DeepCollectionEquality().hash(_justRead),markingAll,failure);

@override
String toString() {
  return 'NoticeListState(notices: $notices, serverTime: $serverTime, filter: $filter, expandedId: $expandedId, pendingIds: $pendingIds, justRead: $justRead, markingAll: $markingAll, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$NoticeListStateCopyWith<$Res> implements $NoticeListStateCopyWith<$Res> {
  factory _$NoticeListStateCopyWith(_NoticeListState value, $Res Function(_NoticeListState) _then) = __$NoticeListStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, DateTime serverTime, NoticeFilter filter, String? expandedId, Set<String> pendingIds, Set<String> justRead, bool markingAll, NoticeActionFailure? failure
});


@override $NoticeActionFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$NoticeListStateCopyWithImpl<$Res>
    implements _$NoticeListStateCopyWith<$Res> {
  __$NoticeListStateCopyWithImpl(this._self, this._then);

  final _NoticeListState _self;
  final $Res Function(_NoticeListState) _then;

/// Create a copy of NoticeListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? serverTime = null,Object? filter = null,Object? expandedId = freezed,Object? pendingIds = null,Object? justRead = null,Object? markingAll = null,Object? failure = freezed,}) {
  return _then(_NoticeListState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,justRead: null == justRead ? _self._justRead : justRead // ignore: cast_nullable_to_non_nullable
as Set<String>,markingAll: null == markingAll ? _self.markingAll : markingAll // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeActionFailure?,
  ));
}

/// Create a copy of NoticeListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeActionFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $NoticeActionFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
