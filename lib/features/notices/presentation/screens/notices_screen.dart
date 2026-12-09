import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/state_message_view.dart';
import '../providers/notice_list_controller.dart';
import '../providers/notice_list_state.dart';
import '../widgets/debug_menu_button.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/swipe_to_toggle_read.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(noticeListControllerProvider.notifier);
    final async = ref.watch(noticeListControllerProvider);

    ref.listen(noticeListControllerProvider, (previous, next) {
      final failure = next.value?.failure;
      if (failure == null || failure == previous?.value?.failure) return;
      final messenger = ScaffoldMessenger.of(context);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(switch (failure.kind) {
              NoticeActionKind.markAll => 'snackbar.markAllFailed'.tr(),
              NoticeActionKind.refresh => 'snackbar.refreshFailed'.tr(),
              NoticeActionKind.markOne =>
                failure.toRead
                    ? 'snackbar.markFailed'.tr()
                    : 'snackbar.markUnreadFailed'.tr(),
            }),
            action: SnackBarAction(
              label: 'actions.retry'.tr(),
              onPressed: () => controller.retry(failure),
            ),
          ),
        );
    });

    final data = async.value;
    final unreadCount = data?.unreadCount ?? 0;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.xs,
                0,
              ),
              child: Row(
                children: [
                  Text(
                    'app.title'.tr(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  if (unreadCount > 0)
                    Semantics(
                      label: 'notice.unreadCount'.tr(args: ['$unreadCount']),
                      child: Badge.count(count: unreadCount),
                    ),
                  const Spacer(),
                  TextButton(
                    onPressed: unreadCount > 0 && !(data?.markingAll ?? false)
                        ? controller.markAllRead
                        : null,
                    child: Text('actions.markAllRead'.tr()),
                  ),
                  const DebugMenuButton(),
                ],
              ),
            ),
            if (data != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: NoticeFilterBar(
                  selected: data.filter,
                  onSelected: controller.setFilter,
                ),
              ),
            Expanded(
              child: async.when(
                loading: () => const NoticeSkeletonList(),
                error: (_, _) => StateMessageView(
                  icon: Icons.warning_amber_rounded,
                  isError: true,
                  title: 'error.loadTitle'.tr(),
                  message: 'error.loadMessage'.tr(),
                  actionLabel: 'actions.retry'.tr(),
                  onAction: controller.retryLoad,
                ),
                data: (state) => _NoticeList(state: state),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoticeList extends ConsumerWidget {
  const _NoticeList({required this.state});

  final NoticeListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(noticeListControllerProvider.notifier);
    final items = state.visible;

    Widget empty() {
      if (state.notices.isEmpty) {
        return StateMessageView(
          icon: Icons.campaign_outlined,
          title: 'empty.title'.tr(),
          message: 'empty.message'.tr(),
        );
      }
      if (state.filter == NoticeFilter.unread) {
        return StateMessageView(
          icon: Icons.check_circle_outline,
          title: 'caughtUp.title'.tr(),
          message: 'caughtUp.message'.tr(),
        );
      }
      return StateMessageView(
        icon: Icons.campaign_outlined,
        title: 'empty.title'.tr(),
        message: 'empty.message'.tr(),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: items.isEmpty
          ? CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverFillRemaining(hasScrollBody: false, child: empty()),
              ],
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (_, i) {
                final notice = items[i];
                return SwipeToToggleRead(
                  key: ValueKey(notice.id),
                  isRead: notice.isRead,
                  onSwiped: () {
                    final toRead = !notice.isRead;
                    controller.setRead(notice.id, isRead: toRead);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            toRead
                                ? 'notice.markedRead'.tr()
                                : 'notice.markedUnread'.tr(),
                          ),
                          action: SnackBarAction(
                            label: 'actions.undo'.tr(),
                            onPressed: () =>
                                controller.setRead(notice.id, isRead: !toRead),
                          ),
                        ),
                      );
                  },
                  child: NoticeCard(
                    notice: notice,
                    serverTime: state.serverTime,
                    expanded: state.expandedId == notice.id,
                    onTap: () => controller.toggleExpanded(notice.id),
                  ),
                );
              },
            ),
    );
  }
}
