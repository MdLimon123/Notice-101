import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switches.freezed.dart';
part 'debug_switches.g.dart';

@freezed
abstract class DebugSwitchesState with _$DebugSwitchesState {
  const factory DebugSwitchesState({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
  }) = _DebugSwitchesState;
}


@Riverpod(keepAlive: true)
class DebugSwitches extends _$DebugSwitches {
  @override
  DebugSwitchesState build() => const DebugSwitchesState();

  void setFailNextLoad(bool value) =>
      state = state.copyWith(failNextLoad: value);

  void setFailNextSave(bool value) =>
      state = state.copyWith(failNextSave: value);

 
  bool takeLoadFailure() {
    final fail = state.failNextLoad;
    if (fail) state = state.copyWith(failNextLoad: false);
    return fail;
  }

  bool takeSaveFailure() {
    final fail = state.failNextSave;
    if (fail) state = state.copyWith(failNextSave: false);
    return fail;
  }
}
