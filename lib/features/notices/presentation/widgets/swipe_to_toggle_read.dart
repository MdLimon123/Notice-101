import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

/// Swipe either way to flip read / unread. The card never leaves the list:
/// [onSwiped] does the toggle and the card snaps back.
class SwipeToToggleRead extends StatelessWidget {
  const SwipeToToggleRead({
    super.key,
    required this.isRead,
    required this.onSwiped,
    required this.child,
  });

  final bool isRead;
  final VoidCallback onSwiped;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Shows what the swipe will do: unread -> mark read, read -> mark unread.
    final icon = isRead ? Icons.mark_email_unread_outlined : Icons.done_all;

    Widget background(Alignment alignment) => Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
      ),
      child: Icon(icon, color: scheme.primary),
    );

    return Dismissible(
      key: ValueKey('swipe_$key'),
      background: background(Alignment.centerLeft),
      secondaryBackground: background(Alignment.centerRight),
      confirmDismiss: (_) async {
        onSwiped();
        return false;
      },
      child: child,
    );
  }
}
