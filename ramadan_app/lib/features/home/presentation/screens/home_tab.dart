import 'package:flutter/material.dart';
import 'package:ramadan_app/features/home/presentation/widgets/daily_tracker_row.dart';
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
    if (keyOrRoute == 'tab:quran') return onOpenTab(1);
    if (keyOrRoute == 'tab:athkar') return onOpenTab(2);
    if (keyOrRoute == 'tab:tracker') return onOpenTab(3);
    if (keyOrRoute == 'tab:settings') return onOpenTab(4);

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
    final w = MediaQuery.of(context).size.width;
    final isSmall = w < 380;
    final pad = isSmall ? 16.0 : 20.0;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF4F1EA), // warm paper
            Color(0xFFEEF3F2), // subtle cool
          ],
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(pad, 14, pad, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'الرئيسية',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => _go(context, '/notifications'),
                          icon: const Icon(Icons.notifications_none_rounded),
                        ),
                        IconButton(
                          onPressed: () => _go(context, 'tab:settings'),
                          icon: const Icon(Icons.settings_outlined),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'بوابة رمضان 🌙',
                      style: TextStyle(
                        fontSize: isSmall ? 16 : 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'اجعل يومك أقرب إلى الله — قرآن، أذكار، إمساكية، وتتبع يومي.',
                      style: TextStyle(
                        color: Colors.black.withOpacity(.65),
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Hero Card with LIVE clock
                    TodayHeroCard(
                      fajrTime: '04:58',
                      maghribTime: '17:42',
                      remainingLabel: 'متبقي على المغرب',
                      remainingTime: '01:18:32',
                      onTap: () => _go(context, '/prayer'),
                    ),

                    const SizedBox(height: 18),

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
                    const SizedBox(height: 18),

                    SectionTitle(
                      title: 'دعاء اليوم',
                      actionText: 'نسخ',
                      onActionTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم نسخ الدعاء ✅')),
                        );
                      },
                    ),
                    const SizedBox(height: 12),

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

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
