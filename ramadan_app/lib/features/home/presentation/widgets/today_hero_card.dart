import 'package:flutter/material.dart';
import 'time_chip.dart';

class TodayHeroCard extends StatelessWidget {
  final double height;
  final String fajrTime;
  final String maghribTime;
  final String remainingLabel;
  final String remainingTime;
  final VoidCallback onTap;

  const TodayHeroCard({
    super.key,
    required this.height,
    required this.fajrTime,
    required this.maghribTime,
    required this.remainingLabel,
    required this.remainingTime,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardHeight = (height * 0.21).clamp(155, 195);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          height: cardHeight.toDouble(),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue.shade900, Colors.blue.shade700],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.wb_twilight_rounded, color: Colors.white),
                  const SizedBox(width: 8),
                  const Text(
                    'مواعيد اليوم',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'تفاصيل',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: TimeChip(
                      label: 'الفجر',
                      time: fajrTime,
                      icon: Icons.nights_stay_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TimeChip(
                      label: 'المغرب',
                      time: maghribTime,
                      icon: Icons.wb_sunny_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    remainingLabel,
                    style: TextStyle(
                      color: Colors.white.withOpacity(.9),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    remainingTime,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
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