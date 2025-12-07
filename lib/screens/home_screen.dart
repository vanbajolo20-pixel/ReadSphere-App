
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/models/book.dart';
import 'package:myapp/providers/book_provider.dart';
import 'package:myapp/utils/app_gradients.dart';
import 'package:myapp/widgets/drawer.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<Book> _searchResults = [];
  List<Book> _displayOtherBooks = [];

  @override
  void initState() {
    super.initState();
    final bookProvider = Provider.of<BookProvider>(context, listen: false);
    _displayOtherBooks = List.from(bookProvider.otherBooks);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final bookProvider = Provider.of<BookProvider>(context, listen: false);
    final query = _searchController.text.toLowerCase();

    if (query.isEmpty && !_isSearching) {
      return;
    }

    final allBooks = [...bookProvider.popularBooks, ...bookProvider.otherBooks];
    setState(() {
       _searchResults = allBooks
          .where((book) =>
              book.title.toLowerCase().contains(query) ||
              book.author.toLowerCase().contains(query))
          .toList();
    });
  }

  void _showFilterMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF004D40),
      builder: (context) {
        return Wrap(
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.sort_by_alpha, color: Colors.white),
              title: const Text('Sort by Title', style: TextStyle(color: Colors.white)),
              onTap: () {
                setState(() {
                  _displayOtherBooks.sort((a, b) => a.title.compareTo(b.title));
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.star, color: Colors.white),
              title: const Text('Sort by Rating', style: TextStyle(color: Colors.white)),
              onTap: () {
                setState(() {
                  _displayOtherBooks.sort((a, b) => b.rating.compareTo(a.rating));
                });
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  AppBar _buildAppBar() {
    if (_isSearching) {
      return AppBar(
        backgroundColor: const Color(0xFF002e2e),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            setState(() {
              _isSearching = false;
              _searchController.clear();
              // Reset the sort order when leaving search
              final bookProvider = Provider.of<BookProvider>(context, listen: false);
              _displayOtherBooks = List.from(bookProvider.otherBooks);
            });
          },
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search books...',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () {
                _searchController.clear();
              },
            ),
        ],
      );
    }

    return AppBar(
      title: const Text('ReadSphere'),
      backgroundColor: const Color(0xFF002e2e),
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Color(0xFF009688)),
          onPressed: () {
            setState(() {
              _isSearching = true;
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.filter_list, color: Color(0xFF009688)),
          onPressed: _showFilterMenu,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);

    return Scaffold(
      appBar: _buildAppBar(),
      drawer: const AppDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: appGradient,
        ),
        child: _isSearching ? _buildSearchResults() : _buildHomeScreen(bookProvider),
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_searchController.text.isEmpty) {
      return const Center(
        child: Text(
          'Search for books by title or author.',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      );
    }
    
    if (_searchResults.isEmpty) {
      return const Center(
        child: Text(
          'No books found.',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final book = _searchResults[index];
        return OtherBookCard(book: book);
      },
    );
  }

  Widget _buildHomeScreen(BookProvider bookProvider) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Popular Books',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 280, // Adjusted height
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: bookProvider.popularBooks.length,
              itemBuilder: (context, index) {
                final book = bookProvider.popularBooks[index];
                return PopularBookCard(book: book);
              },
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Other Books',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final book = _displayOtherBooks[index];
              return OtherBookCard(book: book);
            },
            childCount: _displayOtherBooks.length,
          ),
        ),
      ],
    );
  }
}

class PopularBookCard extends StatelessWidget {
  final Book book;

  const PopularBookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);

    return GestureDetector(
      onTap: () {
        context.push('/book-details', extra: book);
      },
      child: Container(
        width: 180, // Adjusted width
        margin: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.asset(
                      book.coverUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                       errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 40, color: Colors.white70),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.yellow, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            book.rating.toString(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: Icon(
                        book.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: book.isFavorite ? const Color(0xFF009688) : Colors.white,
                      ),
                      onPressed: () {
                        bookProvider.toggleFavorite(book);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class OtherBookCard extends StatelessWidget {
  final Book book;

  const OtherBookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    return GestureDetector(
      onTap: () {
        context.push('/book-details', extra: book);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.asset(
                book.coverUrl,
                width: 80,
                height: 120,
                fit: BoxFit.fill,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 40, color: Colors.white70),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.author,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.yellow, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      book.rating.toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                    book.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: book.isFavorite ? const Color(0xFF009688) : Colors.white,
                  ),
                  onPressed: () {
                    bookProvider.toggleFavorite(book);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
