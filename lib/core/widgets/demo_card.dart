import 'package:flutter/material.dart';

/// Reusable card: live demo + when to use + interview point.
class DemoCard extends StatelessWidget {
  const DemoCard({
    super.key,
    required this.title,
    required this.use,
    required this.interview,
    required this.child,
  });

  final String title;
  final String use;
  final String interview;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: text.titleMedium),
            const SizedBox(height: 4),
            Text(use, style: text.bodySmall),
            const SizedBox(height: 12),
            Center(child: child),
            const SizedBox(height: 12),
            Text('Interview: $interview', style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
