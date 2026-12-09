
part of 'debug_switches.dart';


T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugSwitchesState {

 bool get failNextLoad; bool get failNextSave;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugSwitchesStateCopyWith<DebugSwitchesState> get copyWith => _$DebugSwitchesStateCopyWithImpl<DebugSwitchesState>(this as DebugSwitchesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugSwitchesState&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoad,failNextSave);

@override
String toString() {
  return 'DebugSwitchesState(failNextLoad: $failNextLoad, failNextSave: $failNextSave)';
}


}

/// @nodoc
abstract mixin class $DebugSwitchesStateCopyWith<$Res>  {
  factory $DebugSwitchesStateCopyWith(DebugSwitchesState value, $Res Function(DebugSwitchesState) _then) = _$DebugSwitchesStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave
});




}
/// @nodoc
class _$DebugSwitchesStateCopyWithImpl<$Res>
    implements $DebugSwitchesStateCopyWith<$Res> {
  _$DebugSwitchesStateCopyWithImpl(this._self, this._then);

  final DebugSwitchesState _self;
  final $Res Function(DebugSwitchesState) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,}) {
  return _then(_self.copyWith(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugSwitchesState].
extension DebugSwitchesStatePatterns on DebugSwitchesState {


@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugSwitchesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugSwitchesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}


@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugSwitchesState value)  $default,){
final _that = this;
switch (_that) {
case _DebugSwitchesState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugSwitchesState value)?  $default,){
final _that = this;
switch (_that) {
case _DebugSwitchesState() when $default != null:
return $default(_that);case _:
  return null;

}
}


@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugSwitchesState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave);case _:
  return orElse();

}
}


@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave)  $default,) {final _that = this;
switch (_that) {
case _DebugSwitchesState():
return $default(_that.failNextLoad,_that.failNextSave);case _:
  throw StateError('Unexpected subclass');

}
}



@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave)?  $default,) {final _that = this;
switch (_that) {
case _DebugSwitchesState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave);case _:
  return null;

}
}

}

/// @nodoc


class _DebugSwitchesState implements DebugSwitchesState {
  const _DebugSwitchesState({this.failNextLoad = false, this.failNextSave = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;


@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugSwitchesStateCopyWith<_DebugSwitchesState> get copyWith => __$DebugSwitchesStateCopyWithImpl<_DebugSwitchesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugSwitchesState&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoad,failNextSave);

@override
String toString() {
  return 'DebugSwitchesState(failNextLoad: $failNextLoad, failNextSave: $failNextSave)';
}


}

/// @nodoc
abstract mixin class _$DebugSwitchesStateCopyWith<$Res> implements $DebugSwitchesStateCopyWith<$Res> {
  factory _$DebugSwitchesStateCopyWith(_DebugSwitchesState value, $Res Function(_DebugSwitchesState) _then) = __$DebugSwitchesStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave
});




}
/// @nodoc
class __$DebugSwitchesStateCopyWithImpl<$Res>
    implements _$DebugSwitchesStateCopyWith<$Res> {
  __$DebugSwitchesStateCopyWithImpl(this._self, this._then);

  final _DebugSwitchesState _self;
  final $Res Function(_DebugSwitchesState) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,}) {
  return _then(_DebugSwitchesState(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


