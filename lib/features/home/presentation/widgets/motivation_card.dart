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
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            // ✅ خلفية لطيفة غير بيضاء
            color: const Color(0xFFFBFAF7), // warm off-white
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.black.withOpacity(.06)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.06),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFD6B35A).withOpacity(.18), // gold
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFD6B35A).withOpacity(.30),
                  ),
                ),
                child: const Icon(
                  Icons.wb_incandescent_rounded,
                  color: Color(0xFFD6B35A),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0B2A3A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        height: 1.3,
                        color: const Color(0xFF0B2A3A).withOpacity(.72),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),
              CircleIconButton(
                icon: Icons.copy_rounded,
                onTap: onCopy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}