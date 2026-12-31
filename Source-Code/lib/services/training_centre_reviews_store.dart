import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/training_centre.dart';
import '../models/training_centre_review.dart';

class TrainingCentreReviewsStore extends ChangeNotifier {
  static const _storageKey = 'training_centre_reviews_v1';

  Map<String, List<TrainingCentreReview>> _reviews = {};
  bool _isLoading = true;
  bool _isSaving = false;
  Object? _loadError;
  bool _isDisposed = false;

  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  Object? get loadError => _loadError;
  bool get isReady => !_isLoading && _loadError == null;

  List<TrainingCentreReview> reviewsFor(TrainingCentre centre) =>
      List.unmodifiable(_reviews[centre.name] ?? const []);

  int reviewCount(TrainingCentre centre) =>
      _reviews[centre.name]?.length ?? 0;

  double averageRating(TrainingCentre centre) {
    final reviews = _reviews[centre.name];
    if (reviews == null || reviews.isEmpty) return centre.rating;
    final total = reviews.fold<int>(0, (sum, review) => sum + review.rating);
    return total / reviews.length;
  }

  Future<void> load() async {
    _isLoading = true;
    _loadError = null;
    _notifyIfAlive();
    try {
      final preferences = await SharedPreferences.getInstance();
      final storedReviews = preferences.getString(_storageKey);
      if (storedReviews == null) {
        _reviews = {};
      } else {
        final decoded = jsonDecode(storedReviews);
        if (decoded is! Map<String, dynamic>) {
          throw const FormatException('Saved training centre reviews are invalid.');
        }
        _reviews = {
          for (final entry in decoded.entries)
            entry.key: _decodeReviews(entry.value),
        };
      }
    } catch (error) {
      debugPrint('Failed to load training centre reviews: $error');
      _loadError = error;
    } finally {
      _isLoading = false;
      _notifyIfAlive();
    }
  }

  List<TrainingCentreReview> _decodeReviews(Object? value) {
    if (value is! List) {
      throw const FormatException('Saved training centre reviews are invalid.');
    }
    return value.map(TrainingCentreReview.fromJson).toList(growable: false);
  }

  Future<void> submit({
    required TrainingCentre centre,
    required String studentName,
    required String comment,
    required int rating,
  }) async {
    final trimmedName = studentName.trim();
    final trimmedComment = comment.trim();
    if (trimmedName.isEmpty || trimmedComment.isEmpty || rating < 1 || rating > 5) {
      throw ArgumentError('A name, review, and rating from 1 to 5 are required.');
    }
    if (!isReady || _isSaving) {
      throw StateError('Reviews are not ready to be updated.');
    }

    final review = TrainingCentreReview(
      studentName: trimmedName,
      comment: trimmedComment,
      rating: rating,
      submittedAt: DateTime.now(),
    );
    final updatedReviews = Map<String, List<TrainingCentreReview>>.of(_reviews);
    updatedReviews[centre.name] = [
      review,
      ...?updatedReviews[centre.name],
    ];

    _isSaving = true;
    _notifyIfAlive();
    try {
      final preferences = await SharedPreferences.getInstance();
      final encodedReviews = jsonEncode({
        for (final entry in updatedReviews.entries)
          entry.key: entry.value.map((savedReview) => savedReview.toJson()).toList(),
      });
      final saved = await preferences.setString(_storageKey, encodedReviews);
      if (!saved) {
        throw StateError('Local storage did not confirm the review submission.');
      }
      _reviews = updatedReviews;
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
