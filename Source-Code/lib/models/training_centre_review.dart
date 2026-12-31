class TrainingCentreReview {
  const TrainingCentreReview({
    required this.studentName,
    required this.comment,
    required this.rating,
    required this.submittedAt,
  });

  final String studentName;
  final String comment;
  final int rating;
  final DateTime submittedAt;

  Map<String, Object> toJson() => {
        'studentName': studentName,
        'comment': comment,
        'rating': rating,
        'submittedAt': submittedAt.toIso8601String(),
      };

  factory TrainingCentreReview.fromJson(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('A saved training centre review is invalid.');
    }

    final studentName = value['studentName'];
    final comment = value['comment'];
    final rating = value['rating'];
    final submittedAtValue = value['submittedAt'];
    final submittedAt = submittedAtValue is String
        ? DateTime.tryParse(submittedAtValue)
        : null;

    if (studentName is! String ||
        studentName.trim().isEmpty ||
        comment is! String ||
        comment.trim().isEmpty ||
        rating is! int ||
        rating < 1 ||
        rating > 5 ||
        submittedAt == null) {
      throw const FormatException('A saved training centre review is invalid.');
    }

    return TrainingCentreReview(
      studentName: studentName,
      comment: comment,
      rating: rating,
      submittedAt: submittedAt,
    );
  }
}
