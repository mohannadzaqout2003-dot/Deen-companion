import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_bloc.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_event.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_state.dart';


class TrackerTab extends StatefulWidget {
  const TrackerTab({super.key});

  @override
  State<TrackerTab> createState() => _TrackerTabState();
}

class _TrackerTabState extends State<TrackerTab> {
  @override
  void initState() {
    super.initState();
    context.read<TrackerBloc>().add(TrackerStarted());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _TabHeader(title: 'المتابعة'),
        Expanded(
          child: SafeArea(
            top: false,
            child: BlocBuilder<TrackerBloc, TrackerState>(
              builder: (context, s) {
                if (s.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return LayoutBuilder(
                  builder: (context, c) {
                    final isSmall = c.maxWidth < 380;
                    final pad = isSmall ? 16.0 : 20.0;

                    return ListView(
                      padding: EdgeInsets.fromLTRB(pad, 14, pad, 18),
                      children: [
                        _Hero(
                          dateKey: s.dateKey,
                          percent: (s.overall * 100).round(),
                          progress: s.overall,
                          onReset: () => context.read<TrackerBloc>().add(TrackerResetToday()),
                          onEditTargets: () => _showTargetsDialog(context, s),
                        ),
                        const SizedBox(height: 14),

                        const _SectionTitle(title: 'أهداف اليوم'),
                        const SizedBox(height: 10),

                        _GoalCard(
                          title: 'ورد القرآن',
                          subtitle: 'عدد الصفحات',
                          valueText: '${s.quranPages} / ${s.quranTarget} صفحات',
                          progress: s.quranProgress,
                          icon: Icons.menu_book_rounded,
                          onMinus: () => context.read<TrackerBloc>().add(TrackerDecQuran()),
                          onPlus: () => context.read<TrackerBloc>().add(TrackerIncQuran()),
                          onOpen: () => Navigator.pushNamed(context, '/quran'),
                        ),
                        _GoalCard(
                          title: 'الأذكار',
                          subtitle: 'عدد التكرار',
                          valueText: '${s.athkarCount} / ${s.athkarTarget}',
                          progress: s.athkarProgress,
                          icon: Icons.auto_awesome_rounded,
                          onMinus: () => context.read<TrackerBloc>().add(TrackerDecAthkar()),
                          onPlus: () => context.read<TrackerBloc>().add(TrackerIncAthkar()),
                          onOpen: () => Navigator.pushNamed(context, '/athkar'),
                        ),
                        _GoalCard(
                          title: 'الصدقة',
                          subtitle: 'مبلغ اليوم',
                          valueText: '${s.sadaqa.toStringAsFixed(2)} / ${s.sadaqaTarget.toStringAsFixed(2)} ₪',
                          progress: s.sadaqaProgress,
                          icon: Icons.volunteer_activism_rounded,
                          onMinus: () => context.read<TrackerBloc>().add(TrackerDecSadaqa()),
                          onPlus: () => context.read<TrackerBloc>().add(TrackerIncSadaqa()),
                          onOpen: () {},
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showTargetsDialog(BuildContext context, TrackerState s) async {
    final quran = TextEditingController(text: s.quranTarget.toString());
    final athkar = TextEditingController(text: s.athkarTarget.toString());
    final sadaqa = TextEditingController(text: s.sadaqaTarget.toStringAsFixed(2));

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تعديل الأهداف'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _DialogField(controller: quran, label: 'هدف القرآن (صفحات)'),
            const SizedBox(height: 10),
            _DialogField(controller: athkar, label: 'هدف الأذكار'),
            const SizedBox(height: 10),
            _DialogField(controller: sadaqa, label: 'هدف الصدقة (₪)', isDecimal: true),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('إلغاء')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('حفظ')),
        ],
      ),
    );

    if (ok != true) return;

    final qt = int.tryParse(quran.text.trim());
    final at = int.tryParse(athkar.text.trim());
    final st = double.tryParse(sadaqa.text.trim());

    if (qt == null || qt <= 0 || at == null || at <= 0 || st == null || st <= 0) return;

    context.read<TrackerBloc>().add(
          TrackerSaveTargets(quranTarget: qt, athkarTarget: at, sadaqaTarget: st),
        );
  }
}

/// =======================
/// Widgets (same file)
/// =======================

class _TabHeader extends StatelessWidget {
  final String title;
  const _TabHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      color: Colors.blue.shade800,
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const Spacer(),
          Icon(Icons.track_changes_rounded, color: Colors.white.withOpacity(.9)),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final String dateKey;
  final int percent;
  final double progress;
  final VoidCallback onReset;
  final VoidCallback onEditTargets;

  const _Hero({
    required this.dateKey,
    required this.percent,
    required this.progress,
    required this.onReset,
    required this.onEditTargets,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade800,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.insights_rounded, color: Colors.white),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'إنجاز اليوم: $percent%  •  $dateKey',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                ),
              ),
              IconButton(
                onPressed: onEditTargets,
                icon: const Icon(Icons.edit_rounded, color: Colors.white),
                tooltip: 'تعديل الأهداف',
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white.withOpacity(.18),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              TextButton.icon(
                onPressed: onReset,
                icon: const Icon(Icons.restart_alt_rounded),
                label: const Text('تصفير اليوم'),
                style: TextButton.styleFrom(foregroundColor: Colors.white),
              ),
              const Spacer(),
              Text(
                'هدفك.. استمر 💪',
                style: TextStyle(color: Colors.white.withOpacity(.9), fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16));
  }
}

class _GoalCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String valueText;
  final double progress;
  final IconData icon;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final VoidCallback onOpen;

  const _GoalCard({
    required this.title,
    required this.subtitle,
    required this.valueText,
    required this.progress,
    required this.icon,
    required this.onMinus,
    required this.onPlus,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(.06)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _IconBox(icon: icon),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text(subtitle, style: TextStyle(color: Colors.black.withOpacity(.6))),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: Text(valueText, style: const TextStyle(fontWeight: FontWeight.w800))),
                _MiniBtn(icon: Icons.remove_rounded, onTap: onMinus),
                const SizedBox(width: 10),
                _MiniBtn(icon: Icons.add_rounded, onTap: onPlus),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(value: progress, minHeight: 9),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  final IconData icon;
  const _IconBox({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: Colors.blue.shade800.withOpacity(.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Icon(icon, color: Colors.blue.shade800),
    );
  }
}

class _MiniBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _MiniBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black.withOpacity(.06)),
        ),
        child: Icon(icon),
      ),
    );
  }
}

class _DialogField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool isDecimal;

  const _DialogField({
    required this.controller,
    required this.label,
    this.isDecimal = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: isDecimal
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
