import 'package:flutter/material.dart';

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
    const courses = <(String, String, int, String, IconData)>[
      ('Foundations of UI Design', 'Design', 8, 'Beginner', Icons.draw_outlined),
      ('Flutter for Beginners', 'Technology', 12, 'Beginner', Icons.code_rounded),
      ('Confident Communication', 'Communication', 6, 'All levels', Icons.forum_outlined),
      ('Mindful Wellbeing', 'Wellbeing', 5, 'Beginner', Icons.spa_outlined),
      ('Business Essentials', 'Business', 10, 'Intermediate', Icons.business_center_outlined),
      ('Personal Finance Basics', 'Finance', 7, 'Beginner', Icons.account_balance_wallet_outlined),
    ];
    const trainingCentres = <(String, String, String, String)>[
      ('Northstar Training Centre', 'Austin, TX', '\$240 / course', '4.8'),
      ('BrightPath Learning Hub', 'Seattle, WA', '\$180 / course', '4.7'),
      ('SkillWorks Academy', 'Denver, CO', '\$210 / course', '4.9'),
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
          for (final (title, category, lessonCount, level, icon) in courses)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(icon),
                ),
                title: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('$category - $lessonCount lessons - $level'),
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
          Text('Training centres', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(
            'Compare sample centres by location, fee, and rating.',
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          for (final (name, location, fee, rating) in trainingCentres)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: colors.secondaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded, size: 18, color: Color(0xFFF5A623)),
                              const SizedBox(width: 4),
                              Text(rating, style: theme.textTheme.labelLarge),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined, size: 18, color: colors.onSurfaceVariant),
                        const SizedBox(width: 6),
                        Text(location, style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('Course fee', style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                        const Spacer(),
                        Text(fee, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
