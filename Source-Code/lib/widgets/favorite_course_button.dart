import 'package:flutter/material.dart';

import '../models/course.dart';
import '../services/favorite_courses_store.dart';

class FavoriteCourseButton extends StatelessWidget {
  const FavoriteCourseButton({
    super.key,
    required this.course,
    required this.favorites,
  });

  final Course course;
  final FavoriteCoursesStore favorites;

  Future<void> _toggleFavorite(BuildContext context) async {
    try {
      await favorites.toggle(course);
    } catch (error) {
      debugPrint('Failed to update favorite course: $error');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update favorites. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: favorites,
      builder: (context, _) {
        final isFavorite = favorites.isFavorite(course);
        final tooltip = favorites.loadError != null
            ? 'Favorites unavailable; retry from Saved'
            : isFavorite
                ? 'Remove ${course.title} from favorites'
                : 'Save ${course.title} to favorites';

        return IconButton(
          tooltip: tooltip,
          onPressed: !favorites.isReady || favorites.isSaving
              ? null
              : () => _toggleFavorite(context),
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Theme.of(context).colorScheme.error : null,
          ),
        );
      },
    );
  }
}
