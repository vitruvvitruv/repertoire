import 'package:flutter/material.dart';

import '../../services/settings_service.dart';
import '../settings/settings_dialog.dart';

class GlobalAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leftAction;

  const GlobalAppBar({super.key, required this.title, this.leftAction});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      leading: leftAction,
      title: Text(title),
      actions: const [_SettingsButton()],
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.hexagon_outlined),
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => SettingsDialog(settingsService: settingsService),
        );
      },
    );
  }
}
