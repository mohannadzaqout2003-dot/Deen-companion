import 'package:flutter/material.dart';
import 'tracker_card.dart';

class DailyTrackerRow extends StatelessWidget {
  final void Function(String keyOrRoute) onOpen;

  const DailyTrackerRow({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    const items = <_TrackerItemData>[
      _TrackerItemData(
        title: 'ورد القرآن',
        subtitle: '0 / 4 صفحات',
        progress: 0.0,
        keyOrRoute: 'tab:quran',
        icon: Icons.menu_book_rounded,
      ),
      _TrackerItemData(
        title: 'الأذكار',
        subtitle: '0 / 33',
        progress: 0.0,
        keyOrRoute: 'tab:athkar',
        icon: Icons.auto_awesome_rounded,
      ),
      _TrackerItemData(
        title: 'المتابعة',
        subtitle: 'سجّل إنجازك اليومي',
        progress: 0.0,
        keyOrRoute: 'tab:tracker',
        icon: Icons.track_changes,
      ),
    ];

    return Row(
      children: List.generate(items.length, (i) {
        final e = items[i];
        return Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(end: i == items.length - 1 ? 0 : 10),
            child: TrackerCard(
              icon: e.icon,
              title: e.title,
              subtitle: e.subtitle,
              progress: e.progress,
              onTap: () => onOpen(e.keyOrRoute),
            ),
          ),
        );
      }),
    );
  }
}

class _TrackerItemData {
  final String title;
  final String subtitle;
  final double progress;
  final String keyOrRoute;
  final IconData icon;

  const _TrackerItemData({
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.keyOrRoute,
    required this.icon,
  });
}