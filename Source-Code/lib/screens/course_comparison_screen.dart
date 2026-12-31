import 'package:flutter/material.dart';

import '../models/course.dart';

class CourseComparisonScreen extends StatelessWidget {
  const CourseComparisonScreen({super.key, required this.courses});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Compare courses')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            Text(
              'Course comparison',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              'Compare fees, duration, and learner ratings.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Card(
              clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: [
                    const DataColumn(label: Text('Details')),
                    for (final course in courses)
                      DataColumn(
                        label: SizedBox(
                          width: 160,
                          child: Text(
                            course.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                  ],
                  rows: [
                    DataRow(
                      cells: [
                        const DataCell(Text('Fee')),
                        for (final course in courses) DataCell(Text(course.fee)),
                      ],
                    ),
                    DataRow(
                      cells: [
                        const DataCell(Text('Duration')),
                        for (final course in courses)
                          DataCell(Text(course.duration)),
                      ],
                    ),
                    DataRow(
                      cells: [
                        const DataCell(Text('Rating')),
                        for (final course in courses)
                          DataCell(Text('${course.rating.toStringAsFixed(1)} / 5')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
