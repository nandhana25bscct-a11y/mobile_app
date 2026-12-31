import 'package:flutter/material.dart';

import '../models/training_centre.dart';
import '../services/training_centre_reviews_store.dart';

class TrainingCentreReviewForm extends StatefulWidget {
  const TrainingCentreReviewForm({
    super.key,
    required this.centre,
    required this.reviews,
  });

  final TrainingCentre centre;
  final TrainingCentreReviewsStore reviews;

  @override
  State<TrainingCentreReviewForm> createState() =>
      _TrainingCentreReviewFormState();
}

class _TrainingCentreReviewFormState extends State<TrainingCentreReviewForm> {
  final _formKey = GlobalKey<FormState>();
  final _studentNameController = TextEditingController();
  final _commentController = TextEditingController();
  int _rating = 0;
  bool _showRatingError = false;

  @override
  void dispose() {
    _studentNameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitReview() async {
    final isValid = _formKey.currentState!.validate();
    if (!isValid || _rating == 0) {
      setState(() => _showRatingError = _rating == 0);
      return;
    }

    try {
      await widget.reviews.submit(
        centre: widget.centre,
        studentName: _studentNameController.text,
        comment: _commentController.text,
        rating: _rating,
      );
      if (!mounted) return;
      _formKey.currentState!.reset();
      _studentNameController.clear();
      _commentController.clear();
      setState(() {
        _rating = 0;
        _showRatingError = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your review was submitted.')),
      );
    } catch (error) {
      debugPrint('Failed to submit training centre review: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not submit your review. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Write a student review',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('reviewer_name_field'),
                controller: _studentNameController,
                textCapitalization: TextCapitalization.words,
                maxLength: 80,
                decoration: const InputDecoration(
                  labelText: 'Student name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Enter your name'
                        : null,
              ),
              const SizedBox(height: 8),
              Text(
                'Your rating',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Wrap(
                spacing: 4,
                children: [
                  for (var star = 1; star <= 5; star++)
                    IconButton(
                      key: ValueKey('review_star_$star'),
                      tooltip: star == 1 ? '1 star' : '$star stars',
                      visualDensity: VisualDensity.compact,
                      onPressed: !widget.reviews.isReady ||
                              widget.reviews.isSaving
                          ? null
                          : () => setState(() {
                              _rating = star;
                              _showRatingError = false;
                            }),
                      icon: Icon(
                        star <= _rating
                            ? Icons.star_rounded
                            : Icons.star_border_rounded,
                        color: Colors.amber.shade700,
                        size: 30,
                      ),
                    ),
                ],
              ),
              if (_showRatingError)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Select a star rating',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colors.error),
                  ),
                ),
              const SizedBox(height: 8),
              TextFormField(
                key: const ValueKey('review_comment_field'),
                controller: _commentController,
                minLines: 3,
                maxLines: 5,
                maxLength: 1000,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Your review',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Enter your review'
                        : null,
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  key: const ValueKey('submit_centre_review'),
                  onPressed: !widget.reviews.isReady ||
                          widget.reviews.isSaving
                      ? null
                      : _submitReview,
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('Submit review'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
