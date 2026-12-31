import 'package:flutter/material.dart';

import '../models/course.dart';
import '../models/training_centre.dart';
import '../services/favorite_courses_store.dart';
import '../services/training_centre_reviews_store.dart';
import '../widgets/favorite_course_button.dart';
import '../widgets/training_centre_card.dart';
import 'course_comparison_screen.dart';
import 'course_details_screen.dart';
import 'training_centre_details_screen.dart';
import 'training_centres_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.favorites,
    required this.centreReviews,
  });

  final FavoriteCoursesStore favorites;
  final TrainingCentreReviewsStore centreReviews;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final Set<Course> _selectedCourses = {};

  void _toggleCourseSelection(Course course) {
    setState(() {
      if (!_selectedCourses.add(course)) {
        _selectedCourses.remove(course);
      }
    });
  }

  void _compareSelectedCourses() {
    final courses = sampleCourses
        .where(_selectedCourses.contains)
        .toList(growable: false);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CourseComparisonScreen(courses: courses),
      ),
    );
  }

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
          Text(
            'Select at least two courses to compare their fees, duration, and ratings.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          for (final course in sampleCourses)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                key: ValueKey('explore_course_card_${course.title}'),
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
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      key: ValueKey('compare_course_${course.title}'),
                      tooltip: _selectedCourses.contains(course)
                          ? 'Remove ${course.title} from comparison'
                          : 'Add ${course.title} to comparison',
                      onPressed: () => _toggleCourseSelection(course),
                      icon: Icon(
                        _selectedCourses.contains(course)
                            ? Icons.check_circle
                            : Icons.add_circle_outline,
                      ),
                    ),
                    FavoriteCourseButton(
                      course: course,
                      favorites: widget.favorites,
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CourseDetailsScreen(
                        course: course,
                        favorites: widget.favorites,
                      ),
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 4),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              key: const ValueKey('compare_selected_courses'),
              onPressed: _selectedCourses.length < 2
                  ? null
                  : _compareSelectedCourses,
              icon: const Icon(Icons.compare_arrows),
              label: Text('Compare selected (${_selectedCourses.length})'),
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
                      builder: (_) => TrainingCentresScreen(
                        centreReviews: widget.centreReviews,
                      ),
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
              reviews: widget.centreReviews,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => TrainingCentreDetailsScreen(
                      centre: centre,
                      reviews: widget.centreReviews,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
