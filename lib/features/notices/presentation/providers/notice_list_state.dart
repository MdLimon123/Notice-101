import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_list_state.freezed.dart';

enum NoticeFilter { all, unread, exams, classes, general }

enum NoticeActionKind { markOne, markAll, refresh }

/// [seq] makes two identical failures in a row still count as new.
@freezed
abstract class NoticeActionFailure with _$NoticeActionFailure {
  const factory NoticeActionFailure({
    required NoticeActionKind kind,
    required int seq,
    String? id,

    /// For [NoticeActionKind.markOne]: true = was marking read.
    @Default(true) bool toRead,
  }) = _NoticeActionFailure;
}

@freezed
abstract class NoticeListState with _$NoticeListState {
  const NoticeListState._();

  const factory NoticeListState({
    required List<Notice> notices,
    required DateTime serverTime,
    @Default(NoticeFilter.all) NoticeFilter filter,
    String? expandedId,

    @Default(<String>{}) Set<String> pendingIds,

    @Default(<String>{}) Set<String> justRead,
    @Default(false) bool markingAll,
    NoticeActionFailure? failure,
  }) = _NoticeListState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  Notice? byId(String id) {
    for (final n in notices) {
      if (n.id == id) return n;
    }
    return null;
  }

  List<Notice> get visible => [
    for (final n in notices)
      if (switch (filter) {
        NoticeFilter.all => true,
        NoticeFilter.unread => !n.isRead || justRead.contains(n.id),
        NoticeFilter.exams => n.category == NoticeCategory.exams,
        NoticeFilter.classes => n.category == NoticeCategory.classes,
        NoticeFilter.general => n.category == NoticeCategory.general,
      })
        n,
  ];
}
