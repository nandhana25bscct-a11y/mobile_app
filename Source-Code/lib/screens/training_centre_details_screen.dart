import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/training_centre.dart';
import '../models/training_centre_review.dart';
import '../services/training_centre_reviews_store.dart';
import '../widgets/training_centre_review_form.dart';

class TrainingCentreDetailsScreen extends StatelessWidget {
  const TrainingCentreDetailsScreen({
    super.key,
    required this.centre,
    required this.reviews,
  });

  final TrainingCentre centre;
  final TrainingCentreReviewsStore reviews;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Centre details')),
      body: AnimatedBuilder(
        animation: reviews,
        builder: (context, _) {
          final centreReviews = reviews.reviewsFor(centre);
          final reviewCount = centreReviews.length;
          final reviewCountLabel = reviewCount == 1
              ? '1 student review'
              : '$reviewCount student reviews';
          final averageRating =
              reviews.averageRating(centre).toStringAsFixed(1);
          final ratingText = reviewCount == 0
              ? '$averageRating out of 5'
              : '$averageRating out of 5 - $reviewCountLabel';

          return SafeArea(
            child: ListView(
              key: const ValueKey('training_centre_details_list'),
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
                        value: ratingText,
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
                const SizedBox(height: 16),
                Card(
                  child: Column(
                    children: [
                      _CentreDetailRow(
                        icon: Icons.home_work_outlined,
                        label: 'Address',
                        value: centre.address,
                      ),
                      const Divider(height: 1, indent: 72),
                      _CentreDetailRow(
                        icon: Icons.phone_outlined,
                        label: 'Phone',
                        value: centre.phone,
                      ),
                      const Divider(height: 1, indent: 72),
                      _CentreDetailRow(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: centre.email,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            FilledButton.icon(
                              key: const ValueKey('call_training_centre'),
                              onPressed: () {
                                final phone = centre.phone.replaceAll(
                                  RegExp(r'[^0-9+]'),
                                  '',
                                );
                                _launchContactAction(
                                  context,
                                  Uri(scheme: 'tel', path: phone),
                                  'call',
                                );
                              },
                              icon: const Icon(Icons.call_outlined),
                              label: const Text('Call'),
                            ),
                            OutlinedButton.icon(
                              key: const ValueKey('email_training_centre'),
                              onPressed: () => _launchContactAction(
                                context,
                                Uri(scheme: 'mailto', path: centre.email),
                                'email',
                              ),
                              icon: const Icon(Icons.email_outlined),
                              label: const Text('Email'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Student reviews',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                if (reviews.isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (reviews.loadError != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Could not load student reviews.'),
                      TextButton.icon(
                        onPressed: reviews.load,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  )
                else if (centreReviews.isEmpty)
                  Text(
                    'No student reviews yet. Be the first to share your experience.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  )
                else
                  for (final review in centreReviews)
                    _ReviewCard(review: review),
                const SizedBox(height: 16),
                TrainingCentreReviewForm(
                  centre: centre,
                  reviews: reviews,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

Future<void> _launchContactAction(
  BuildContext context,
  Uri uri,
  String action,
) async {
  try {
    final didLaunch = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!didLaunch) {
      throw StateError('No application could handle the $action link.');
    }
  } catch (error) {
    debugPrint('Unable to launch training centre $action action: $error');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          action == 'call'
              ? 'Could not open a phone app to call this centre.'
              : 'Could not open an email app.',
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});

  final TrainingCentreReview review;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    review.studentName,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                for (var star = 1; star <= 5; star++)
                  Icon(
                    star <= review.rating
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: Colors.amber.shade700,
                    size: 18,
                  ),
                const SizedBox(width: 4),
                Text('${review.rating}/5', style: theme.textTheme.labelMedium),
              ],
            ),
            const SizedBox(height: 8),
            Text(review.comment),
            const SizedBox(height: 8),
            Text(
              MaterialLocalizations.of(context)
                  .formatMediumDate(review.submittedAt.toLocal()),
              style: theme.textTheme.bodySmall,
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
