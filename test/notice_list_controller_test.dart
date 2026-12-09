import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/providers/notice_data_providers.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_list_controller.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_list_state.dart';

class FakeRepository implements NoticeRepository {
  bool failSaves = false;
  int markReadCalls = 0;
  Completer<void>? gate;

  static Notice notice(String id, {required bool isRead, int minute = 0}) =>
      Notice(
        id: id,
        category: NoticeCategory.general,
        titleEn: 't$id',
        titleBn: 't$id',
        bodyEn: 'b$id',
        bodyBn: 'b$id',
        publishedAt: DateTime(2026, 12, 9, 10, minute),
        isRead: isRead,
      );

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) async =>
      NoticeFeed(
        serverTime: DateTime(2026, 12, 9, 12),
        notices: [
          notice('a', isRead: false, minute: 1),
          notice('b', isRead: false, minute: 2),
          notice('c', isRead: true, minute: 3),
        ],
      );

  @override
  Future<void> markRead(String id) async {
    markReadCalls++;
    await gate?.future;
    if (failSaves) throw const NoticeFailure(NoticeFailureType.save);
  }

  @override
  Future<void> markUnread(String id) async {
    await gate?.future;
    if (failSaves) throw const NoticeFailure(NoticeFailureType.save);
  }

  @override
  Future<void> markAllRead() async {
    await gate?.future;
    if (failSaves) throw const NoticeFailure(NoticeFailureType.save);
  }
}

void main() {
  late FakeRepository repo;
  late ProviderContainer container;

  Future<NoticeListState> loaded() =>
      container.read(noticeListControllerProvider.future);

  NoticeListState current() =>
      container.read(noticeListControllerProvider).requireValue;

  setUp(() {
    repo = FakeRepository();
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
  });

  test('loads notices newest first and counts unread', () async {
    final state = await loaded();
    expect(state.notices.map((n) => n.id), ['c', 'b', 'a']);
    expect(state.unreadCount, 2);
  });

  test('markRead is optimistic and the badge counts down at once', () async {
    await loaded();
    repo.gate = Completer<void>();
    final controller = container.read(noticeListControllerProvider.notifier);

    final future = controller.markRead('a');
    expect(current().byId('a')!.isRead, isTrue);
    expect(current().unreadCount, 1);

    repo.gate!.complete();
    await future;
    expect(current().byId('a')!.isRead, isTrue);
    expect(current().pendingIds, isEmpty);
  });

  test('a failed save rolls back to unread and reports a failure', () async {
    await loaded();
    repo.failSaves = true;
    final controller = container.read(noticeListControllerProvider.notifier);

    await controller.markRead('a');

    expect(current().byId('a')!.isRead, isFalse);
    expect(current().unreadCount, 2);
    expect(current().failure?.kind, NoticeActionKind.markOne);
    expect(current().failure?.id, 'a');

    repo.failSaves = false;
    await controller.retry(current().failure!);
    expect(current().byId('a')!.isRead, isTrue);
  });

  test('double tap while saving sends only one request', () async {
    await loaded();
    repo.gate = Completer<void>();
    final controller = container.read(noticeListControllerProvider.notifier);

    final first = controller.markRead('a');
    final second = controller.markRead('a');
    repo.gate!.complete();
    await Future.wait([first, second]);

    expect(repo.markReadCalls, 1);
  });

  test('mark all read rolls back only what it changed', () async {
    await loaded();
    repo.failSaves = true;
    final controller = container.read(noticeListControllerProvider.notifier);

    await controller.markAllRead();

    expect(current().unreadCount, 2);
    expect(current().markingAll, isFalse);
    expect(current().failure?.kind, NoticeActionKind.markAll);
  });

  test('opening a card expands it and marks it read', () async {
    await loaded();
    final controller = container.read(noticeListControllerProvider.notifier);

    controller.toggleExpanded('a');
    expect(current().expandedId, 'a');
    expect(current().byId('a')!.isRead, isTrue);

    controller.toggleExpanded('a');
    expect(current().expandedId, isNull);
  });

  test('swipe to unread rolls back when the save fails', () async {
    await loaded();
    final controller = container.read(noticeListControllerProvider.notifier);

    await controller.setRead('c', isRead: false);
    expect(current().byId('c')!.isRead, isFalse);

    repo.failSaves = true;
    await controller.setRead('c', isRead: true);
    await controller.setRead('b', isRead: true);
    expect(current().byId('b')!.isRead, isFalse);

    await controller.setRead('c', isRead: true);
    expect(current().byId('c')!.isRead, isFalse);
    expect(current().failure?.toRead, isTrue);
  });
}
