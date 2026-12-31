import 'package:flutter/material.dart';

import '../models/training_centre.dart';

class TrainingCentreDetailsScreen extends StatelessWidget {
  const TrainingCentreDetailsScreen({super.key, required this.centre});

  final TrainingCentre centre;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Centre details')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                centre.isOnline ? Icons.laptop_chromebook_rounded : Icons.location_city_rounded,
                size: 64,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Chip(label: Text(centre.isOnline ? 'Online training centre' : 'Nearby training centre')),
            const SizedBox(height: 8),
            Text(
              centre.name,
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              centre.description,
              style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  _CentreDetailRow(
                    icon: centre.isOnline ? Icons.public_rounded : Icons.location_on_outlined,
                    label: 'Location',
                    value: centre.location,
                  ),
                  const Divider(height: 1, indent: 72),
                  _CentreDetailRow(
                    icon: Icons.payments_outlined,
                    label: 'Course fee',
                    value: centre.fee,
                  ),
                  const Divider(height: 1, indent: 72),
                  _CentreDetailRow(
                    icon: Icons.star_outline_rounded,
                    label: 'Rating',
                    value: '${centre.rating.toStringAsFixed(1)} out of 5',
                  ),
                  const Divider(height: 1, indent: 72),
                  _CentreDetailRow(
                    icon: Icons.school_outlined,
                    label: 'Learning format',
                    value: centre.isOnline ? 'Online' : 'In person',
                  ),
                  const Divider(height: 1, indent: 72),
                  _CentreDetailRow(
                    icon: Icons.category_outlined,
                    label: 'Course categories',
                    value: centre.categories.join(', '),
                  ),
                  if (centre.distance case final distance?) ...[
                    const Divider(height: 1, indent: 72),
                    _CentreDetailRow(
                      icon: Icons.near_me_outlined,
                      label: 'Distance',
                      value: distance,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CentreDetailRow extends StatelessWidget {
  const _CentreDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListTile(
      leading: Icon(icon, color: colors.primary),
      title: Text(label, style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
      subtitle: Text(value, style: theme.textTheme.titleSmall),
    );
  }
}
