import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/debug_switches.dart';

/// Overflow menu: language switch and the "fail next load / save" switches
/// used to demo the error state and the rollback.
class DebugMenuButton extends ConsumerWidget {
  const DebugMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final switches = ref.watch(debugSwitchesProvider);
    final notifier = ref.read(debugSwitchesProvider.notifier);
    final isBangla = context.locale.languageCode == 'bn';

    return PopupMenuButton<VoidCallback>(
      icon: const Icon(Icons.more_vert),
      onSelected: (action) => action(),
      itemBuilder: (_) => [
        CheckedPopupMenuItem(
          value: () => notifier.setFailNextLoad(!switches.failNextLoad),
          checked: switches.failNextLoad,
          child: Text('debug.failNextLoad'.tr()),
        ),
        CheckedPopupMenuItem(
          value: () => notifier.setFailNextSave(!switches.failNextSave),
          checked: switches.failNextSave,
          child: Text('debug.failNextSave'.tr()),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
          child: Text(isBangla ? 'English' : 'বাংলা'),
        ),
      ],
    );
  }
}
