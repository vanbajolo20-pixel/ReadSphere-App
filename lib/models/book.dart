import 'package:myapp/models/review.dart';

class Book {
  final String title;
  final String author;
  final String coverUrl;
  final String description;
  bool isFavorite;
  final String? userId;
  List<Review> reviews;
  double initialRating;

  Book({
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.description,
    this.isFavorite = false,
    this.userId,
    List<Review>? reviews,
    this.initialRating = 0.0, required rating,
  }) : reviews = reviews ?? [];

  double get rating {
    if (reviews.isEmpty) {
      return initialRating;
    }
    return reviews.map((review) => review.rating).reduce((a, b) => a + b) /
        reviews.length;
  }
}
