import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

/// "Just now", "2 h ago", "Yesterday", "Mon" or "Dec 2", compared with the
/// server time so the mock data always reads the same.
String relativeTime(BuildContext context, DateTime time, DateTime now) {
  final diff = now.difference(time);
  if (diff.inMinutes < 1) return 'time.justNow'.tr();
  if (diff.inMinutes < 60) {
    return 'time.minutesAgo'.tr(args: ['${diff.inMinutes}']);
  }

  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(time.year, time.month, time.day);
  final days = today.difference(day).inDays;
  if (days == 0) return 'time.hoursAgo'.tr(args: ['${diff.inHours}']);
  if (days == 1) return 'time.yesterday'.tr();

  final locale = context.locale.toString();
  return days < 7
      ? DateFormat.E(locale).format(time)
      : DateFormat.MMMd(locale).format(time);
}
