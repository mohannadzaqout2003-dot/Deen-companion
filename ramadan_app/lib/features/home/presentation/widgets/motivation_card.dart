import 'package:flutter/material.dart';
import 'circle_icon_button.dart';

class MotivationCard extends StatelessWidget {
  final String title;
  final String body;
  final VoidCallback onCopy;
  final VoidCallback onTap;

  const MotivationCard({
    super.key,
    required this.title,
    required this.body,
    required this.onCopy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black.withOpacity(.06)),
          ),
          child: Row(
            children: [
              const Icon(Icons.wb_incandescent_rounded),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 6),
                    Text(body, style: const TextStyle(height: 1.25)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              CircleIconButton(icon: Icons.copy_rounded, onTap: onCopy),
            ],
          ),
        ),
      ),
    );
  }
}