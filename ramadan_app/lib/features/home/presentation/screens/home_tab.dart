import 'package:flutter/material.dart';
import 'package:ramadan_app/features/home/presentation/widgets/daily_tracker_row.dart';
import 'package:ramadan_app/features/home/presentation/widgets/greeting_header.dart';
import 'package:ramadan_app/features/home/presentation/widgets/home_app_bar.dart';
import 'package:ramadan_app/features/home/presentation/widgets/home_top_actions.dart';
import 'package:ramadan_app/features/home/presentation/widgets/motivation_card.dart';
import 'package:ramadan_app/features/home/presentation/widgets/quick_services_grid.dart';
import 'package:ramadan_app/features/home/presentation/widgets/section_title.dart';
import 'package:ramadan_app/features/home/presentation/widgets/today_hero_card.dart';

class HomeTab extends StatelessWidget {
  final void Function(int index) onOpenTab;
  final void Function(String route) onOpenRoute;

  const HomeTab({
    super.key,
    required this.onOpenTab,
    required this.onOpenRoute,
  });

  void _go(BuildContext context, String keyOrRoute) {
    // تبويبات
    if (keyOrRoute == 'tab:quran') return onOpenTab(1);
    if (keyOrRoute == 'tab:athkar') return onOpenTab(2);
    if (keyOrRoute == 'tab:tracker') return onOpenTab(3);
    if (keyOrRoute == 'tab:settings') return onOpenTab(4);

    // Routes خارجية
    try {
      onOpenRoute(keyOrRoute);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('هذه الصفحة غير جاهزة حالياً 👷‍♂️')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Column(
        children: [
          const HomeAppBar(title: 'الرئيسية'),
          Expanded(
            child: SafeArea(
              top: false,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmall = constraints.maxWidth < 380;
                  final pad = isSmall ? 16.0 : 20.0;

                  return SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(pad, 14, pad, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeTopActions(
                          onNotifications: () => _go(context, '/notifications'),
                          onSettings: () => _go(context, 'tab:settings'),
                        ),
                        const SizedBox(height: 14),

                        const GreetingHeader(
                          title: 'بوابة رمضان',
                          subtitle: 'رمضان كريم 🌙 — اجعل يومك أقرب إلى الله',
                        ),
                        const SizedBox(height: 16),

                        TodayHeroCard(
                          height: h,
                          fajrTime: '04:58',
                          maghribTime: '17:42',
                          remainingLabel: 'متبقي على المغرب',
                          remainingTime: '01:18:32',
                          onTap: () => _go(context, '/prayer'),
                        ),
                        const SizedBox(height: 18),

                        SectionTitle(
                          title: 'خدمات رمضان',
                          actionText: 'عرض الكل',
                          onActionTap: () => _go(context, '/all'),
                        ),
                        const SizedBox(height: 12),

                        QuickServicesGrid(
                          onOpen: (keyOrRoute) => _go(context, keyOrRoute),
                        ),
                        const SizedBox(height: 18),

                        SectionTitle(
                          title: 'متابعة يومية',
                          actionText: 'تعديل',
                          onActionTap: () => _go(context, 'tab:tracker'),
                        ),
                        const SizedBox(height: 12),

                        DailyTrackerRow(
                          onOpen: (keyOrRoute) => _go(context, keyOrRoute),
                        ),
                        const SizedBox(height: 20),

                        MotivationCard(
                          title: 'دعاء اليوم',
                          body:
                              'اللهم اجعل لنا في هذا اليوم نورًا، وفرجًا، ورزقًا، وسترًا.',
                          onCopy: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('تم نسخ الدعاء ✅')),
                            );
                          },
                          onTap: () => _go(context, '/dua'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
