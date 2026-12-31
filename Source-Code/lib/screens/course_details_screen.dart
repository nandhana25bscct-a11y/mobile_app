import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/favorite_courses_store.dart';
import '../widgets/favorite_course_button.dart';
import 'course_enrollment_screen.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({
    super.key,
    required this.course,
    required this.favorites,
  });

  final Course course;
  final FavoriteCoursesStore favorites;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  bool _isEnrolled = false;

  Future<void> _enroll() async {
    final enrolled = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => CourseEnrollmentScreen(course: widget.course),
      ),
    );
    if (!mounted || enrolled != true) return;

    setState(() => _isEnrolled = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Enrollment saved for this session: ${widget.course.title}.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final course = widget.course;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course details'),
        actions: [
          FavoriteCourseButton(
            course: course,
            favorites: widget.favorites,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          key: const ValueKey('course_details_list'),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(course.icon, size: 64, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              children: [
                Chip(label: Text(course.category)),
                Chip(label: Text(course.level)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              course.title,
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              course.description,
              style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  _CourseDetailRow(
                    icon: Icons.payments_outlined,
                    label: 'Course fee',
                    value: course.fee,
                  ),
                  const Divider(height: 1, indent: 72),
                  _CourseDetailRow(
                    icon: Icons.schedule_outlined,
                    label: 'Duration',
                    value: course.duration,
                  ),
                  const Divider(height: 1, indent: 72),
                  _CourseDetailRow(
                    icon: Icons.fact_check_outlined,
                    label: 'Eligibility',
                    value: course.eligibility,
                  ),
                  const Divider(height: 1, indent: 72),
                  _CourseDetailRow(
                    icon: Icons.menu_book_outlined,
                    label: 'Lessons',
                    value: '${course.lessonCount} lessons',
                  ),
                  const Divider(height: 1, indent: 72),
                  _CourseDetailRow(
                    icon: Icons.star_outline_rounded,
                    label: 'Rating',
                    value: '${course.rating.toStringAsFixed(1)} / 5',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isEnrolled ? null : _enroll,
                icon: Icon(_isEnrolled ? Icons.check_rounded : Icons.school_outlined),
                label: Text(_isEnrolled ? 'Enrolled' : 'Enroll now'),
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              ),
            ),
            if (_isEnrolled) ...[
              const SizedBox(height: 12),
              Text(
                'Enrollment is saved for this session only. No payment was taken.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CourseDetailRow extends StatelessWidget {
  const _CourseDetailRow({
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
