
class Book {
  final String title;
  final String author;
  final String coverUrl;
  final double rating;
  bool isFavorite;

  Book({
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.rating,
    this.isFavorite = false,
  });
}
