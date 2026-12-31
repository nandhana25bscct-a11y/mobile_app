import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Learning progress')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          children: [
            Text('Your progress', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Every lesson gets you closer to your goals.', style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant)),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Weekly learning goal', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 14),
                    const LinearProgressIndicator(value: 0.6, minHeight: 8),
                    const SizedBox(height: 10),
                    Text('3 of 5 learning hours', style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.local_fire_department_outlined, color: colors.tertiary),
                title: const Text('2-day learning streak'),
                subtitle: const Text('Keep showing up for yourself.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
