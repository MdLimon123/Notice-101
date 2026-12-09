import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/relative_time.dart';
import '../../domain/entities/notice.dart';

/// One notice. Unread = bold title, tinted card, accent border and a "New"
/// label (never colour alone). Read = faded. Tapping expands it in place.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.serverTime,
    required this.expanded,
    required this.onTap,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool expanded;
  final VoidCallback onTap;

  static IconData _icon(NoticeCategory c) => switch (c) {
    NoticeCategory.exams => Icons.assignment_outlined,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.campaign_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;
    final meta =
        '${relativeTime(context, notice.publishedAt, serverTime)} · '
        '${'categories.${notice.category.name}'.tr()}';

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      // Read cards fade back, but an opened card stays fully readable.
      opacity: unread || expanded ? 1 : 0.6,
      child: Card(
        margin: EdgeInsets.zero,
        color: unread ? scheme.primaryContainer : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          side: BorderSide(
            color: unread ? scheme.primary : scheme.outlineVariant,
            width: unread ? 1.5 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.md),
                  ),
                  child: Icon(_icon(notice.category), color: scheme.primary),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notice.title(lang),
                        style: text.titleSmall?.copyWith(
                          fontWeight: unread
                              ? FontWeight.w800
                              : FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        meta,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                        alignment: Alignment.topCenter,
                        child: expanded
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  top: AppSpacing.md,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      notice.body(lang),
                                      style: text.bodyMedium,
                                    ),
                                    if (notice.link != null) ...[
                                      const SizedBox(height: AppSpacing.md),
                                      Chip(
                                        avatar: const Icon(
                                          Icons.attach_file,
                                          size: 18,
                                        ),
                                        label: Text('notice.attachment'.tr()),
                                      ),
                                    ],
                                  ],
                                ),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ],
                  ),
                ),
                if (unread) ...[
                  const SizedBox(width: AppSpacing.sm),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.circle, size: 8, color: scheme.primary),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'notice.new'.tr(),
                        style: text.labelLarge?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
