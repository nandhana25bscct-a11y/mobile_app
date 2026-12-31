import 'package:flutter/material.dart';

import '../models/training_centre.dart';
import '../services/training_centre_reviews_store.dart';
import '../utils/external_launcher.dart';
import '../utils/training_centre_maps_uri.dart';

class TrainingCentreCard extends StatelessWidget {
  const TrainingCentreCard({
    super.key,
    required this.centre,
    required this.reviews,
    required this.onTap,
  });

  final TrainingCentre centre;
  final TrainingCentreReviewsStore reviews;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          centre.name,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: reviews,
                        builder: (context, _) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star_rounded, size: 18, color: Colors.amber.shade700),
                            const SizedBox(width: 4),
                            Text(
                              reviews.averageRating(centre).toStringAsFixed(1),
                              style: theme.textTheme.labelLarge,
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.home_work_outlined,
                        size: 18,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          centre.address,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        centre.isOnline ? Icons.public_rounded : Icons.location_on_outlined,
                        size: 18,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          centre.location,
                          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ),
                      if (centre.distance case final distance?)
                        Text(
                          '$distance away',
                          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Courses: ${centre.categories.join(', ')}',
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        'Course fee',
                        style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                      const Spacer(),
                      Text(
                        centre.fee,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    centre.isOnline ? 'Online' : 'Nearby',
                    style: theme.textTheme.labelMedium?.copyWith(color: colors.primary),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
            child: Align(
              alignment: Alignment.centerRight,
              child: centre.isOnline
                  ? Tooltip(
                      message: 'This online centre has no physical location.',
                      child: OutlinedButton.icon(
                        onPressed: null,
                        icon: const Icon(Icons.public_rounded),
                        label: const Text('Online only'),
                      ),
                    )
                  : TextButton.icon(
                      key: ValueKey('view_location_${centre.name}'),
                      onPressed: () => launchExternalUri(
                        context,
                        uri: trainingCentreMapsUri(centre),
                        failureMessage: 'Could not open Google Maps for this centre.',
                      ),
                      icon: const Icon(Icons.map_outlined),
                      label: const Text('View location'),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
