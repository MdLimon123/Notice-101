import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../providers/notice_list_state.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final ValueChanged<NoticeFilter> onSelected;

  static String _label(NoticeFilter f) => switch (f) {
    NoticeFilter.all => 'filters.all'.tr(),
    NoticeFilter.unread => 'filters.unread'.tr(),
    NoticeFilter.exams => 'categories.exams'.tr(),
    NoticeFilter.classes => 'categories.classes'.tr(),
    NoticeFilter.general => 'categories.general'.tr(),
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        for (final f in NoticeFilter.values)
          ChoiceChip(
            label: Text(_label(f)),
            selected: f == selected,
            onSelected: (_) => onSelected(f),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
            ),
          ),
      ],
    );
  }
}
