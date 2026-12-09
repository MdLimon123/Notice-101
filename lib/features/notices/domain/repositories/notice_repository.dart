import '../entities/notice_feed.dart';

/// Throws [NoticeFailure] when a call fails.
abstract interface class NoticeRepository {
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false});

  Future<void> markRead(String id);

  Future<void> markUnread(String id);

  Future<void> markAllRead();
}
