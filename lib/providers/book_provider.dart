import 'package:flutter/material.dart';
import 'package:myapp/models/book.dart';

class BookProvider with ChangeNotifier {
  final List<Book> _popularBooks = [
    Book(title: 'A Study in Scarlet', author: 'Arthur Conan Doyle', coverUrl: 'assets/images/Sherlock Holmes A Study in Scarlet.jpg', rating: 5.0),
    Book(title: 'The Adventures of Sherlock Holmes', author: 'Arthur Conan Doyle', coverUrl: 'assets/images/The Adventures of Sherlock Holmes by Valerie Tripp - Macy\'s.jpg', rating: 5.0),
    Book(title: 'The Hound of the Baskervilles', author: 'Arthur Conan Doyle', coverUrl: 'assets/images/THE HOUND OF THE BASKERVILLES.jpg', rating: 5.0),
    Book(title: 'The Lord of the Rings', author: 'J.R.R. Tolkien', coverUrl: 'assets/images/Reading _The Lord Of The Rings_.jpg', rating: 4.5),
    Book(title: 'The Hobbit', author: 'J.R.R. Tolkien', coverUrl: 'assets/images/The Hobbit.jpg', rating: 4.8),
    Book(title: 'Pride and Prejudice', author: 'Jane Austen', coverUrl: 'assets/images/Pride and Prejudice Norwegian (Norwegian Edition).jpg', rating: 4.7),
    Book(title: 'To Kill a Mockingbird', author: 'Harper Lee', coverUrl: 'assets/images/To Kill a Mocking Bird.jpg', rating: 4.6),
    Book(title: '1984', author: 'George Orwell', coverUrl: 'assets/images/1984.jpg', rating: 4.9),
  ];

  final List<Book> _otherBooks = [
    Book(title: 'The Catcher in the Rye', author: 'J.D. Salinger', coverUrl: 'assets/images/The catcher in the rye.jpg', rating: 4.1),
    Book(title: 'The Great Gatsby', author: 'F. Scott Fitzgerald', coverUrl: 'assets/images/The Great Gatsby_ Annotated classic includes Biography of F_ Scott Fitzgerald.jpg', rating: 4.3),
    Book(title: 'Brave New World', author: 'Aldous Huxley', coverUrl: 'assets/images/aldous huxley - brave new world, 1932.jpg', rating: 4.2),
    Book(title: 'Moby Dick', author: 'Herman Melville', coverUrl: 'assets/images/Herman Melville_ Moby Dick (1851).jpg', rating: 3.8),
    Book(title: 'War and Peace', author: 'Leo Tolstoy', coverUrl: 'assets/images/War and Peace.jpg', rating: 4.0),
    Book(title: 'The Adventures of Huckleberry Finn', author: 'Mark Twain', coverUrl: 'assets/images/Vintage Book_ The Adventures of Huckleberry Finn….jpg', rating: 4.0),
    Book(title: 'The Odyssey', author: 'Homer', coverUrl: 'assets/images/One of the most celebrated epics of all time, The….jpg', rating: 4.4),
    Book(title: 'Crime and Punishment', author: 'Fyodor Dostoevsky', coverUrl: 'assets/images/Crime and Punishment.jpg', rating: 4.5),
    Book(title: 'Don Quixote', author: 'Miguel de Cervantes', coverUrl: 'assets/images/Don Quixote of the Mancha retold by Judge Parry ; New York _ J_ Lane (1920).jpg', rating: 4.2),
    Book(title: 'Frankenstein', author: 'Mary Shelley', coverUrl: 'assets/images/Frankenstein _ Editorial Alma.jpg', rating: 4.1),
  ];

  List<Book> get popularBooks => _popularBooks;
  List<Book> get otherBooks => _otherBooks;
  List<Book> get favoriteBooks => _popularBooks.where((book) => book.isFavorite).toList() + _otherBooks.where((book) => book.isFavorite).toList();

  void toggleFavorite(Book book) {
    book.isFavorite = !book.isFavorite;
    notifyListeners();
  }
}
