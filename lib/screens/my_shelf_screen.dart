import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/providers/book_provider.dart';
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/utils/app_gradients.dart';
import 'package:provider/provider.dart';

class MyShelfScreen extends StatelessWidget {
  const MyShelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final favoriteBooks = bookProvider.favoriteBooks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Shelf'),
        centerTitle: true,
        backgroundColor: const Color(0xFF002e2e),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: appGradient,
        ),
        child: ListView.builder(
          itemCount: favoriteBooks.length,
          itemBuilder: (context, index) {
            final book = favoriteBooks[index];
            return GestureDetector(
              onTap: () {
                context.push('/book-details', extra: book);
              },
              child: OtherBookCard(book: book),
            );
          },
        ),
      ),
    );
  }
}
