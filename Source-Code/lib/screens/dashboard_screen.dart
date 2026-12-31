import 'package:flutter/material.dart';

import '../widgets/skillflow_logo.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Row(
            children: [
              const SkillFlowLogo(size: 36),
              const SizedBox(width: 8),
              Text('SkillFlow', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const Spacer(),
              CircleAvatar(
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                child: const Text('A'),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text('Good morning, Alex', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Ready to make progress on a new skill?', style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('YOUR NEXT CHAPTER', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                const Text('Small steps.\nBig skills.', style: TextStyle(color: Colors.white, fontSize: 28, height: 1.15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                const Text('Explore practical learning paths made for your goals.', style: TextStyle(color: Colors.white)),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onExplore,
                  style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: colors.primary),
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore skills'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('Continue learning', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(color: colors.secondaryContainer, borderRadius: BorderRadius.circular(14)),
                        child: Icon(Icons.draw_outlined, color: colors.onSecondaryContainer),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('UI Design Basics', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                            Text('Lesson 3 of 8', style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: colors.onSurfaceVariant),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const LinearProgressIndicator(value: 0.375, minHeight: 6),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
