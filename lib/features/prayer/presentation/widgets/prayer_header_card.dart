import 'package:flutter/material.dart';

class PrayerHeaderCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onOpenCalendar;

  const PrayerHeaderCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onOpenCalendar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.blue.shade800.withOpacity(.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.mosque_rounded, color: Colors.blue.shade800),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.black.withOpacity(.65))),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: onOpenCalendar,
            icon: const Icon(Icons.calendar_month_rounded),
            label: const Text('الإمساكية'),
          ),
        ],
      ),
    );
  }
}