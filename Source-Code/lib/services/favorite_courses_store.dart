import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/course.dart';

class FavoriteCoursesStore extends ChangeNotifier {
  static const _storageKey = 'favorite_course_titles';

  Set<String> _courseTitles = {};
  bool _isLoading = true;
  bool _isSaving = false;
  Object? _loadError;
  bool _isDisposed = false;

  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  Object? get loadError => _loadError;
  bool get isReady => !_isLoading && _loadError == null;

  bool isFavorite(Course course) => _courseTitles.contains(course.title);

  List<Course> get savedCourses => sampleCourses
      .where((course) => _courseTitles.contains(course.title))
      .toList(growable: false);

  Future<void> load() async {
    _isLoading = true;
    _loadError = null;
    _notifyIfAlive();
    try {
      final preferences = await SharedPreferences.getInstance();
      _courseTitles =
          (preferences.getStringList(_storageKey) ?? const <String>[]).toSet();
    } catch (error) {
      debugPrint('Failed to load favorite courses: $error');
      _loadError = error;
    } finally {
      _isLoading = false;
      _notifyIfAlive();
    }
  }

  Future<void> toggle(Course course) async {
    if (!isReady || _isSaving) {
      throw StateError('Favorites are not ready to be updated.');
    }

    final updatedTitles = Set<String>.of(_courseTitles);
    if (!updatedTitles.add(course.title)) {
      updatedTitles.remove(course.title);
    }

    _isSaving = true;
    _notifyIfAlive();
    try {
      final preferences = await SharedPreferences.getInstance();
      final titlesToSave = updatedTitles.toList()..sort();
      final saved = await preferences.setStringList(_storageKey, titlesToSave);
      if (!saved) {
        throw StateError('Local storage did not confirm the favorite update.');
      }
      _courseTitles = updatedTitles;
    } finally {
      _isSaving = false;
      _notifyIfAlive();
    }
  }

  void _notifyIfAlive() {
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
