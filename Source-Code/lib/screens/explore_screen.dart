import 'package:flutter/material.dart';

import '../models/course.dart';
import '../models/training_centre.dart';
import '../widgets/training_centre_card.dart';
import 'course_details_screen.dart';
import 'training_centre_details_screen.dart';
import 'training_centres_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final skills = <(String, String, IconData)>[
      ('Design', 'Visual creativity', Icons.palette_outlined),
      ('Technology', 'Digital tools', Icons.code_rounded),
      ('Communication', 'Express your ideas', Icons.forum_outlined),
      ('Wellbeing', 'Healthy habits', Icons.spa_outlined),
      ('Business', 'Leadership and planning', Icons.business_center_outlined),
      ('Finance', 'Money essentials', Icons.account_balance_wallet_outlined),
    ];
    return SafeArea(
      child: ListView(
        key: const ValueKey('explore_screen_list'),
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Text('Find your next skill', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Choose a path and learn at your own pace.', style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: 20),
          Text(
            'Available skill courses',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          for (final course in sampleCourses)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(course.icon),
                ),
                title: Text(
                  course.title,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${course.category} - ${course.lessonCount} lessons - ${course.level}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CourseDetailsScreen(course: course),
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 20),
          Text(
            'Browse by skill',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: skills.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 168,
            ),
            itemBuilder: (context, index) {
              final (title, subtitle, icon) = skills[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, size: 34, color: colors.primary),
                      const SizedBox(height: 12),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Training centres',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const TrainingCentresScreen(),
                    ),
                  );
                },
                child: const Text('View all centres'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Browse nearby and online learning options.',
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          for (final centre in sampleTrainingCentres.take(2))
            TrainingCentreCard(
              centre: centre,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => TrainingCentreDetailsScreen(centre: centre),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
