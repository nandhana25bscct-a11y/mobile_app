import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/favorite_courses_store.dart';
import '../widgets/favorite_course_button.dart';
import 'course_details_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.onExplore,
    required this.favorites,
  });

  final VoidCallback onExplore;
  final FavoriteCoursesStore favorites;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: favorites,
      builder: (context, _) {
        if (favorites.isLoading) {
          return const SafeArea(child: Center(child: CircularProgressIndicator()));
        }
        if (favorites.loadError != null) {
          return SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Could not load saved courses.',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: favorites.load,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final courses = favorites.savedCourses;
        if (courses.isEmpty) return _buildEmptyState(context);
        return _buildSavedCourses(context, courses);
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bookmark_border_rounded, size: 56, color: colors.primary),
              const SizedBox(height: 16),
              Text(
                'No saved skills yet',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Your saved learning paths will appear here.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: onExplore,
                icon: const Icon(Icons.explore_outlined),
                label: const Text('Explore skills'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSavedCourses(BuildContext context, List<Course> courses) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Text(
            'Saved courses',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          for (final course in courses)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                key: ValueKey('saved_course_card_${course.title}'),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(course.icon),
                ),
                title: Text(course.title),
                subtitle: Text('${course.fee} - ${course.duration}'),
                trailing: FavoriteCourseButton(
                  course: course,
                  favorites: favorites,
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CourseDetailsScreen(
                        course: course,
                        favorites: favorites,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
