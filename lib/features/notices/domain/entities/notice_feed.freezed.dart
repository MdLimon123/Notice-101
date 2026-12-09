
part of 'notice_feed.dart';



T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeed {

 DateTime get serverTime; List<Notice> get notices;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedCopyWith<NoticeFeed> get copyWith => _$NoticeFeedCopyWithImpl<NoticeFeed>(this as NoticeFeed, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeed&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, notices));
}


@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(notices));

@override
String toString() {
  return 'NoticeFeed(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class $NoticeFeedCopyWith<$Res>  {
  factory $NoticeFeedCopyWith(NoticeFeed value, $Res Function(NoticeFeed) _then) = _$NoticeFeedCopyWithImpl;
@useResult
$Res call({
 DateTime serverTime, List<Notice> notices
});




}
/// @nodoc
class _$NoticeFeedCopyWithImpl<$Res>
    implements $NoticeFeedCopyWith<$Res> {
  _$NoticeFeedCopyWithImpl(this._self, this._then);

  final NoticeFeed _self;
  final $Res Function(NoticeFeed) _then;


@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_self.copyWith(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeed].
extension NoticeFeedPatterns on NoticeFeed {


@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeed() when $default != null:
return $default(_that);case _:
  return orElse();

}
}


@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeed value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeed():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}


@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeed value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeed() when $default != null:
return $default(_that);case _:
  return null;

}
}


@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime serverTime,  List<Notice> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeed() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return orElse();

}
}


@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime serverTime,  List<Notice> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeed():
return $default(_that.serverTime,_that.notices);case _:
  throw StateError('Unexpected subclass');

}
}


@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime serverTime,  List<Notice> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeed() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeed implements NoticeFeed {
  const _NoticeFeed({required this.serverTime, required final  List<Notice> notices}): _notices = notices;
  

@override final  DateTime serverTime;
 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}



@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedCopyWith<_NoticeFeed> get copyWith => __$NoticeFeedCopyWithImpl<_NoticeFeed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeed&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other._notices, _notices));
}


@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));

@override
String toString() {
  return 'NoticeFeed(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedCopyWith<$Res> implements $NoticeFeedCopyWith<$Res> {
  factory _$NoticeFeedCopyWith(_NoticeFeed value, $Res Function(_NoticeFeed) _then) = __$NoticeFeedCopyWithImpl;
@override @useResult
$Res call({
 DateTime serverTime, List<Notice> notices
});




}
/// @nodoc
class __$NoticeFeedCopyWithImpl<$Res>
    implements _$NoticeFeedCopyWith<$Res> {
  __$NoticeFeedCopyWithImpl(this._self, this._then);

  final _NoticeFeed _self;
  final $Res Function(_NoticeFeed) _then;


@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticeFeed(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,
  ));
}


}


