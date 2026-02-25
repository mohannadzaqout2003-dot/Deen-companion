import 'package:flutter/material.dart';
import 'circle_icon_button.dart';

class HomeTopActions extends StatelessWidget {
  final VoidCallback onNotifications;
  final VoidCallback onSettings;

  const HomeTopActions({
    super.key,
    required this.onNotifications,
    required this.onSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: onNotifications,
        ),
        const SizedBox(width: 10),
        CircleIconButton(
          icon: Icons.settings_outlined,
          onTap: onSettings,
        ),
      ],
    );
  }
}