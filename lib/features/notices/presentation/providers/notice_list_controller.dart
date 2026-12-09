import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/providers/notice_data_providers.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import 'notice_list_state.dart';

part 'notice_list_controller.g.dart';

@riverpod
class NoticeListController extends _$NoticeListController {
  int _failureSeq = 0;

  NoticeRepository get _repo => ref.read(noticeRepositoryProvider);

  @override
  Future<NoticeListState> build() => _load();

  Future<NoticeListState> _load() async {
    final feed = await _repo.fetchNotices();
    return NoticeListState(
      notices: _sorted(feed.notices),
      serverTime: feed.serverTime,
    );
  }

  /// Full reload after a failed first load: shows the skeletons again.
  Future<void> retryLoad() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }

  /// Pull to refresh. Keeps the current list if the refresh fails.
  Future<void> refresh() async {
    final current = state.value;
    if (current == null) return retryLoad();
    try {
      final feed = await _repo.fetchNotices();
      if (!ref.mounted) return;
      _update((s) {
        final pending = s.pendingIds;
        final fresh = [
          for (final n in feed.notices)
            if (pending.contains(n.id)) n.copyWith(isRead: true) else n,
        ];
        return s.copyWith(
          notices: _sorted(fresh),
          serverTime: feed.serverTime,
          justRead: {},
        );
      });
    } on NoticeFailure {
      if (!ref.mounted) return;
      _fail(NoticeActionKind.refresh);
    }
  }

  void setFilter(NoticeFilter filter) =>
      _update((s) => s.copyWith(filter: filter, justRead: {}));

  /// Tap on a card: expand or collapse it, and mark it read when opened.
  void toggleExpanded(String id) {
    final current = state.value;
    if (current == null) return;
    final opening = current.expandedId != id;
    _update((s) => s.copyWith(expandedId: opening ? id : null));
    if (opening) markRead(id);
  }

  /// Optimistic: the notice turns read at once and the badge counts down.
  /// If the save fails it goes back to unread and the screen offers Retry.
  Future<void> markRead(String id) async {
    final current = state.value;
    final notice = current?.byId(id);
    if (current == null || notice == null) return;
    if (notice.isRead || current.pendingIds.contains(id)) return;

    _update(
      (s) => s.copyWith(
        notices: _setRead(s.notices, {id}, true),
        pendingIds: {...s.pendingIds, id},
        justRead: {...s.justRead, id},
      ),
    );
    try {
      await _repo.markRead(id);
      if (!ref.mounted) return;
      _update((s) => s.copyWith(pendingIds: {...s.pendingIds}..remove(id)));
    } on NoticeFailure {
      if (!ref.mounted) return;
      _update(
        (s) => s.copyWith(
          notices: _setRead(s.notices, {id}, false),
          pendingIds: {...s.pendingIds}..remove(id),
          justRead: {...s.justRead}..remove(id),
        ),
      );
      _fail(NoticeActionKind.markOne, id: id);
    }
  }

  Future<void> markAllRead() async {
    final current = state.value;
    if (current == null || current.markingAll || current.unreadCount == 0) {
      return;
    }
    final ids = {
      for (final n in current.notices)
        if (!n.isRead) n.id,
    };

    _update(
      (s) =>
          s.copyWith(notices: _setRead(s.notices, ids, true), markingAll: true),
    );
    try {
      await _repo.markAllRead();
      if (!ref.mounted) return;
      _update((s) => s.copyWith(markingAll: false));
    } on NoticeFailure {
      if (!ref.mounted) return;
      _update(
        (s) => s.copyWith(
          notices: _setRead(s.notices, ids, false),
          markingAll: false,
        ),
      );
      _fail(NoticeActionKind.markAll);
    }
  }

  /// Called by the snackbar's Retry action.
  Future<void> retry(NoticeActionFailure failure) {
    return switch (failure.kind) {
      NoticeActionKind.markOne => markRead(failure.id!),
      NoticeActionKind.markAll => markAllRead(),
      NoticeActionKind.refresh => refresh(),
    };
  }

  void _fail(NoticeActionKind kind, {String? id}) {
    _update(
      (s) => s.copyWith(
        failure: NoticeActionFailure(kind: kind, id: id, seq: ++_failureSeq),
      ),
    );
  }

  void _update(NoticeListState Function(NoticeListState) change) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(change(current));
  }

  static List<Notice> _setRead(
    List<Notice> notices,
    Set<String> ids,
    bool isRead,
  ) => [
    for (final n in notices)
      if (ids.contains(n.id)) n.copyWith(isRead: isRead) else n,
  ];

  static List<Notice> _sorted(List<Notice> notices) =>
      [...notices]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
}
