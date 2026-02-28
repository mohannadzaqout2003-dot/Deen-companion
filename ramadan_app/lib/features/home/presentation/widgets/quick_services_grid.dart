import 'package:flutter/material.dart';
import 'service_card.dart';

class QuickServicesGrid extends StatelessWidget {
  final void Function(String keyOrRoute) onOpen;

  const QuickServicesGrid({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;

        final crossAxisCount = w < 380 ? 3 : 4;
        final spacing = w < 380 ? 10.0 : 12.0;

        const items = <_ServiceItemData>[
          _ServiceItemData(
            title: 'القرآن',
            icon: Icons.menu_book_rounded,
            keyOrRoute: 'tab:quran',
          ),
          _ServiceItemData(
            title: 'الأذكار',
            icon: Icons.auto_awesome_rounded,
            keyOrRoute: 'tab:athkar',
          ),
          _ServiceItemData(
            title: 'التسبيح',
            icon: Icons.fingerprint_rounded,
            keyOrRoute: '/tasbih',
          ),
          _ServiceItemData(
            title: 'أدعية',
            icon: Icons.favorite_rounded,
            keyOrRoute: '/dua',
          ),
          _ServiceItemData(
            title: 'الصلاة',
            icon: Icons.mosque_rounded,
            keyOrRoute: '/prayer',
          ),
          _ServiceItemData(
            title: 'إمساكية',
            icon: Icons.calendar_month_rounded,
            keyOrRoute: '/calendar',
          ),
          _ServiceItemData(
            title: 'زكاة',
            icon: Icons.payments_rounded,
            keyOrRoute: '/zakat',
          ),
          _ServiceItemData(
            title: 'صدقة',
            icon: Icons.volunteer_activism_rounded,
            keyOrRoute: '/sadaqa',
          ),
        ];

        return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: 1.02,
          ),
          itemBuilder: (context, i) {
            final item = items[i];
            return ServiceCard(
              title: item.title,
              icon: item.icon,
              onTap: () => onOpen(item.keyOrRoute),
              // ✅ ألوان جديدة للـ ServiceCard (لازم نعدل ServiceCard شوي تحت)
              bgColor: const Color(0xFFFBFAF7),
              iconBg: const Color(0xFFD6B35A),
              iconColor: const Color(0xFF0B2A3A),
              textColor: const Color(0xFF102A33),
            );
          },
        );
      },
    );
  }
}

class _ServiceItemData {
  final String title;
  final IconData icon;
  final String keyOrRoute;

  const _ServiceItemData({
    required this.title,
    required this.icon,
    required this.keyOrRoute,
  });
}