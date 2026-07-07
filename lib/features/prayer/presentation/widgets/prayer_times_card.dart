import 'package:flutter/material.dart';

class PrayerTimesCard extends StatelessWidget {
  final Map<String, String> timings;

  const PrayerTimesCard({super.key, required this.timings});

  @override
  Widget build(BuildContext context) {
    final items = <MapEntry<String, String>>[
      MapEntry('الفجر', timings['Fajr'] ?? ''),
      MapEntry('الظهر', timings['Dhuhr'] ?? ''),
      MapEntry('العصر', timings['Asr'] ?? ''),
      MapEntry('المغرب', timings['Maghrib'] ?? ''),
      MapEntry('العشاء', timings['Isha'] ?? ''),
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('مواقيت اليوم', style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          ...items.map((e) => _RowItem(label: e.key, value: e.value)),
        ],
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  final String label;
  final String value;

  const _RowItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
        ],
      ),
    );
  }
}