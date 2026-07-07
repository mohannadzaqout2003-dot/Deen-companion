import 'package:flutter/material.dart';

/// صفحة عامة بتصميم موحد لكل الخدمات (تقدر تستبدلها لاحقًا لكل خدمة)
class _BaseFeatureScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final String subtitle;
  final List<_QuickAction> actions;

  const _BaseFeatureScreen({
    required this.title,
    required this.icon,
    required this.subtitle,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade800.withOpacity(.08),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.black.withOpacity(.06)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade800.withOpacity(.12),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(icon, color: Colors.blue.shade800),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.black.withOpacity(.65),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            if (actions.isNotEmpty) ...[
              const Text(
                'اختصارات',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: actions.map((a) {
                  return InkWell(
                    onTap: a.onTap == null ? null : () => a.onTap!(context),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Colors.black.withOpacity(.06),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(a.icon, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            a.title,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
            ],

            const _DevNoteCard(),
          ],
        ),
      ),
    );
  }
}

class _DevNoteCard extends StatelessWidget {
  const _DevNoteCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'هذه صفحة جاهزة كبداية. لاحقًا نضيف البيانات والـ API/Firestore حسب كل خدمة.',
              style: TextStyle(
                color: Colors.black.withOpacity(.7),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction {
  final String title;
  final IconData icon;
  final void Function(BuildContext context)? onTap;

  const _QuickAction({required this.title, required this.icon, this.onTap});
}

/// =======================
/// الصفحات المطلوبة
/// =======================

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التسبيح')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue.shade800.withOpacity(.08),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.black.withOpacity(.06)),
                ),
                child: const Text(
                  'سبّح الله واذكرْه 🌿',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Center(
                  child: Container(
                    width: 180,
                    height: 180,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: Colors.black.withOpacity(.06)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.06),
                          blurRadius: 16,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Text(
                      '$count',
                      style: TextStyle(
                        fontSize: 46,
                        fontWeight: FontWeight.w900,
                        color: Colors.blue.shade800,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => setState(() => count = 0),
                      icon: const Icon(Icons.restart_alt_rounded),
                      label: const Text('تصفير'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => setState(() => count++),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('تسبيح'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DuaScreen extends StatelessWidget {
  const DuaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseFeatureScreen(
      title: 'الأدعية',
      icon: Icons.favorite_rounded,
      subtitle: 'أدعية يومية + إمكانية نسخ الدعاء ومشاركته.',
      actions: [
        _QuickAction(
          title: 'دعاء اليوم',
          icon: Icons.wb_incandescent_rounded,
          onTap: (ctx) {},
        ),
        _QuickAction(
          title: 'أدعية مختصرة',
          icon: Icons.short_text_rounded,
          onTap: (ctx) {},
        ),
      ],
    );
  }
}

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseFeatureScreen(
      title: 'الإمساكية',
      icon: Icons.calendar_month_rounded,
      subtitle: 'إمساكية رمضان حسب مدينتك (سحور/إفطار).',
      actions: [
        _QuickAction(
          title: 'تغيير المدينة',
          icon: Icons.location_on_outlined,
          onTap: (ctx) {},
        ),
      ],
    );
  }
}

class ZakatScreen extends StatelessWidget {
  const ZakatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseFeatureScreen(
      title: 'الزكاة',
      icon: Icons.payments_rounded,
      subtitle: 'حاسبة زكاة مبسّطة + حفظ النتائج.',
      actions: [
        _QuickAction(
          title: 'حاسبة الزكاة',
          icon: Icons.calculate_rounded,
          onTap: (ctx) {},
        ),
      ],
    );
  }
}

class SadaqaScreen extends StatelessWidget {
  const SadaqaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseFeatureScreen(
      title: 'الصدقة',
      icon: Icons.volunteer_activism_rounded,
      subtitle: 'تسجيل الصدقة اليومية ومتابعة المجموع.',
      actions: [
        _QuickAction(
          title: 'إضافة صدقة',
          icon: Icons.add_rounded,
          onTap: (ctx) {},
        ),
      ],
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseFeatureScreen(
      title: 'الإشعارات',
      icon: Icons.notifications_none_rounded,
      subtitle: 'هنا تعرض إشعارات التطبيق والتنبيهات.',
      actions: const [],
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseFeatureScreen(
      title: 'الإعدادات',
      icon: Icons.settings_outlined,
      subtitle: 'تعديل اللغة/الثيم/التنبيهات/المدينة…',
      actions: const [],
    );
  }
}

class AllServicesScreen extends StatelessWidget {
  const AllServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      ('القرآن', Icons.menu_book_rounded, '/quran'),
      ('الأذكار', Icons.auto_awesome_rounded, '/athkar'),
      ('التسبيح', Icons.fingerprint_rounded, '/tasbih'),
      ('الأدعية', Icons.favorite_rounded, '/dua'),
      ('الصلاة', Icons.mosque_rounded, '/prayer'),
      ('الإمساكية', Icons.calendar_month_rounded, '/calendar'),
      ('الزكاة', Icons.payments_rounded, '/zakat'),
      ('الصدقة', Icons.volunteer_activism_rounded, '/sadaqa'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('كل الخدمات')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final e = items[i];
          return InkWell(
            onTap: () => Navigator.pushNamed(context, e.$3),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black.withOpacity(.06)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade800.withOpacity(.10),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(e.$2, color: Colors.blue.shade800),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      e.$1,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
