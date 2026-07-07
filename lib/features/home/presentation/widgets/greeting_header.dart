import 'package:flutter/material.dart';

class GreetingHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const GreetingHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: t.bodyMedium?.copyWith(
            color: Colors.black.withOpacity(.65),
            height: 1.35,
          ),
        ),
      ],
    );
  }
}