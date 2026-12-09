// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeListController)
const noticeListControllerProvider = NoticeListControllerProvider._();

final class NoticeListControllerProvider
    extends $AsyncNotifierProvider<NoticeListController, NoticeListState> {
  const NoticeListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeListControllerHash();

  @$internal
  @override
  NoticeListController create() => NoticeListController();
}

String _$noticeListControllerHash() =>
    r'7284645b355cc75e1f7ed5dfc5a0a353c26bbdd6';

abstract class _$NoticeListController extends $AsyncNotifier<NoticeListState> {
  FutureOr<NoticeListState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<NoticeListState>, NoticeListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeListState>, NoticeListState>,
              AsyncValue<NoticeListState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
