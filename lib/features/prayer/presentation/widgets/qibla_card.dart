import 'package:flutter/material.dart';

class QiblaCard extends StatelessWidget {
  final double? qiblaDegrees;
  final VoidCallback onRequestGps;

  const QiblaCard({
    super.key,
    required this.qiblaDegrees,
    required this.onRequestGps,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(.06)),
      ),
      child: Row(
        children: [
          const Icon(Icons.explore_rounded),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('القبلة', style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(
                  qiblaDegrees == null
                      ? 'فعّل GPS لعرض اتجاه القبلة'
                      : 'اتجاه القبلة: ${qiblaDegrees!.toStringAsFixed(1)}°',
                  style: TextStyle(color: Colors.black.withOpacity(.65)),
                ),
              ],
            ),
          ),
          if (qiblaDegrees == null)
            TextButton(onPressed: onRequestGps, child: const Text('تفعيل')),
        ],
      ),
    );
  }
}