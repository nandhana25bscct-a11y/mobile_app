import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/favorite_courses_store.dart';
import '../widgets/favorite_course_button.dart';
import '../widgets/skillflow_logo.dart';
import 'course_details_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.onExplore,
    required this.favorites,
    required this.displayName,
  });

  final VoidCallback onExplore;
  final FavoriteCoursesStore favorites;
  final String displayName;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final query = _searchQuery.trim().toLowerCase();
    final courses = sampleCourses.take(3).where((course) {
      return query.isEmpty || course.title.toLowerCase().contains(query);
    });

    return SafeArea(
      child: ListView(
        key: const ValueKey('dashboard_screen_list'),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Row(
            children: [
              const SkillFlowLogo(size: 36),
              const SizedBox(width: 8),
              Text(
                'SkillFlow',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              CircleAvatar(
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                child: Text(
                  widget.displayName.isEmpty
                      ? 'A'
                      : widget.displayName[0].toUpperCase(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Welcome back, ${widget.displayName.split(' ').first}',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            'What would you like to learn today?',
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          TextField(
            key: const ValueKey('home_course_search'),
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search course names',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close_rounded),
                    ),
              filled: true,
              fillColor: colors.surfaceContainerLow,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Featured courses',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(
                onPressed: widget.onExplore,
                child: const Text('Explore skills'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (courses.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Text(
                'No featured courses match your search.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
            )
          else
            for (final course in courses)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  key: ValueKey('featured_course_card_${course.title}'),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(course.icon, color: colors.onPrimaryContainer),
                  ),
                  title: Text(
                    course.title,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${course.category} - ${course.lessonCount} lessons'),
                  trailing: FavoriteCourseButton(
                    course: course,
                    favorites: widget.favorites,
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
        ],
      ),
    );
  }
}
