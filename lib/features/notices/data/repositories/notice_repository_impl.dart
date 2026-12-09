import '../../domain/entities/notice_failure.dart';
import '../../domain/entities/notice_feed.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_local_data_source.dart';
import '../datasources/notice_remote_data_source.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this.remote, required this.local});

  final NoticeRemoteDataSource remote;
  final NoticeLocalDataSource local;

  /// Ids from the last successful fetch, used by [markAllRead].
  List<String> _knownIds = const [];

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) async {
    try {
      final dto = await remote.getNotices(unreadOnly: unreadOnly);
      final feed = dto.toEntity(local.readState());
      if (!unreadOnly) _knownIds = [for (final n in feed.notices) n.id];
      return feed;
    } catch (_) {
      throw const NoticeFailure(NoticeFailureType.load);
    }
  }

  @override
  Future<void> markRead(String id) async {
    try {
      await remote.markRead(id);
      await local.setRead([id], isRead: true);
    } catch (_) {
      throw const NoticeFailure(NoticeFailureType.save);
    }
  }

  @override
  Future<void> markUnread(String id) async {
    try {
      await remote.markUnread(id);
      await local.setRead([id], isRead: false);
    } catch (_) {
      throw const NoticeFailure(NoticeFailureType.save);
    }
  }

  @override
  Future<void> markAllRead() async {
    try {
      await remote.markAllRead();
      await local.setRead(_knownIds, isRead: true);
    } catch (_) {
      throw const NoticeFailure(NoticeFailureType.save);
    }
  }
}
