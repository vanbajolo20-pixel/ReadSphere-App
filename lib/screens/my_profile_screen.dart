import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/models/book.dart';
import 'package:myapp/providers/book_provider.dart';
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/utils/app_gradients.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  final ImagePicker _picker = ImagePicker();
  String? _profileImagePath;
  String _username = 'Guest';
  String _bio = 'No bio yet.';
  List<String> _genres = [];

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  bool _isEditing = false;

  final List<String> _genreOptions = [
    'Fiction', 'Mystery', 'Thriller', 'Horror', 'Science-Fiction', 'Fantasy',
    'Historical', 'Romance', 'Adventure', 'Young-Adult', 'Children', 'Satire',
    'Humor', 'Biography', 'Autobiography', 'Memoir', 'Self-Help', 'History',
    'Science', 'Technology', 'Philosophy', 'Religion', 'Spirituality', 'Travel',
    'True-Crime', 'Essay', 'Journalism', 'Cookbook', 'Business', 'Economics',
    'Finance', 'Poetry', 'Drama', 'Graphic', 'Comics', 'Textbook', 'Reference',
    'Manual', 'How-To', 'DIY', 'Crime', 'Dystopian', 'Paranormal', 'Contemporary',
    'Classic', 'Magical-Realism', 'Epic', 'Mythology', 'Folklore', 'Western',
    'Spy', 'War', 'Detective'
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('currentUser');
    if (email != null) {
      final users = prefs.getStringList('users') ?? [];
      for (var userString in users) {
        final user = jsonDecode(userString);
        if (user['email'] == email) {
          setState(() {
            _username = user['username'] ?? 'Guest';
            _bio = user['bio'] ?? 'No bio yet.';
            _profileImagePath = user['profileImagePath'];
            _genres = List<String>.from(user['genres'] ?? []);
            _usernameController.text = _username;
            _bioController.text = _bio;
          });
          break;
        }
      }
    }
  }

  Future<void> _saveUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('currentUser');
    if (email != null) {
      final users = prefs.getStringList('users') ?? [];
      final updatedUsers = <String>[];

      for (var userString in users) {
        final user = jsonDecode(userString);
        if (user['email'] == email) {
          user['username'] = _usernameController.text;
          user['bio'] = _bioController.text;
          user['profileImagePath'] = _profileImagePath;
          user['genres'] = _genres;
        }
        updatedUsers.add(jsonEncode(user));
      }

      await prefs.setStringList('users', updatedUsers);
      setState(() {
        _username = _usernameController.text;
        _bio = _bioController.text;
        _isEditing = false;
      });

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile Updated!')),
      );
    }
  }

  Future<void> _pickImage() async {
    if (!_isEditing) return;
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImagePath = pickedFile.path;
      });
    }
  }

  void _addGenreDialog() {
    showDialog(
      context: context,
      builder: (context) {
        String? selectedGenre;
        return AlertDialog(
          backgroundColor: const Color(0xFF004D40),
          title: const Text('Add Genre', style: TextStyle(color: Colors.white)),
          content: DropdownButtonFormField<String>(
            dropdownColor: const Color(0xFF004D40),
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white54),
              ),
            ),
            hint: const Text('Select a genre', style: TextStyle(color: Colors.white70)),
            items: _genreOptions.map((String genre) {
              final isSelected = _genres.contains(genre);
              return DropdownMenuItem<String>(
                value: genre,
                enabled: !isSelected,
                child: Text(
                  genre,
                  style: TextStyle(color: isSelected ? Colors.grey : Colors.white),
                ),
              );
            }).toList(),
            onChanged: (newValue) {
              selectedGenre = newValue;
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                if (selectedGenre != null && !_genres.contains(selectedGenre)) {
                  setState(() {
                    _genres.add(selectedGenre!);
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Add', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _showAllGenresDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF004D40),
          title: const Text('All Genres', style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Wrap(
              spacing: 6.0,
              runSpacing: 6.0,
              children: _genres.map((genre) {
                return Chip(
                  padding: const EdgeInsets.all(4.0),
                  backgroundColor: const Color(0xFF004D40),
                  label: Text(genre, style: const TextStyle(color: Colors.white, fontSize: 12)),
                  onDeleted: _isEditing
                      ? () {
                          setState(() {
                            _genres.remove(genre);
                            Navigator.pop(context); // Close the dialog
                            _showAllGenresDialog(); // Reopen to reflect the change
                          });
                        }
                      : null,
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final favoriteBooks = bookProvider.favoriteBooks;

    List<Widget> genreChips;
    if (_genres.length > 5) {
      genreChips = _genres.take(5).map<Widget>((genre) {
        return Chip(
          padding: const EdgeInsets.all(4.0),
          backgroundColor: const Color(0xFF004D40),
          label: Text(genre, style: const TextStyle(color: Colors.white, fontSize: 12)),
          onDeleted: _isEditing
              ? () {
                  setState(() {
                    _genres.remove(genre);
                  });
                }
              : null,
        );
      }).toList();
      genreChips.add(
        InkWell(
          onTap: _showAllGenresDialog,
          child: const Chip(
            padding: EdgeInsets.all(4.0),
            backgroundColor: Color(0xFF00695C),
            label: Text('Others...', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
      );
    } else {
      genreChips = _genres.map<Widget>((genre) {
        return Chip(
          padding: const EdgeInsets.all(4.0),
          backgroundColor: const Color(0xFF004D40),
          label: Text(genre, style: const TextStyle(color: Colors.white, fontSize: 12)),
          onDeleted: _isEditing
              ? () {
                  setState(() {
                    _genres.remove(genre);
                  });
                }
              : null,
        );
      }).toList();
    }


    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text('My Profile'),
        backgroundColor: const Color(0xFF002e2e),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: appGradient),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: _profileImagePath != null
                          ? FileImage(File(_profileImagePath!))
                          : const AssetImage('assets/images/default_avatar.png') as ImageProvider,
                    ),
                    if (_isEditing)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xFF009688),
                            shape: BoxShape.circle,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(Icons.edit, color: Colors.white, size: 20),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _isEditing
                  ? TextField(
                      controller: _usernameController,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter username',
                        hintStyle: TextStyle(color: Colors.white70),
                      ),
                    )
                  : Text(
                      _username,
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
              const SizedBox(height: 10),
              _isEditing
                  ? Column(
                    children: [
                      TextField(
                          controller: _bioController,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: const TextStyle(color: Colors.white70, fontSize: 16),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Tell us about yourself',
                            hintStyle: TextStyle(color: Colors.white54),
                             contentPadding: EdgeInsets.symmetric(vertical: 8.0),
                          ),
                        ),
                        const Divider(color: Colors.white54, thickness: 1, height: 1,)
                    ],
                  )
                  : Text(
                      _bio.isNotEmpty && _bio != 'No bio yet.' ? _bio : 'No bio yet.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _bio.isNotEmpty && _bio != 'No bio yet.' ? Colors.white70 : Colors.grey, fontSize: 16),
                    ),
              const SizedBox(height: 30),
              _buildSectionTitle('Favorite Genres', _isEditing ? _addGenreDialog : null),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 6.0,
                  runSpacing: 6.0,
                  children: genreChips,
                ),
              ),
              const SizedBox(height: 30),
              _buildSectionTitle('Favorite Books', null),
              const SizedBox(height: 10),
              _buildFavoriteBooks(favoriteBooks),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_isEditing) {
            _saveUserData();
          } else {
            setState(() {
              _isEditing = true;
            });
          }
        },
        backgroundColor: const Color(0xFF009688),
        child: Icon(_isEditing ? Icons.save : Icons.edit),
      ),
    );
  }

  Widget _buildSectionTitle(String title, VoidCallback? onAdd) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        if (onAdd != null)
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: onAdd,
          ),
      ],
    );
  }

  Widget _buildFavoriteBooks(List<Book> favoriteBooks) {
    if (favoriteBooks.isEmpty) {
      return const Text('No favorite books yet.', style: TextStyle(color: Colors.white70));
    }

    final booksToShow = favoriteBooks.take(3).toList();

    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: booksToShow.length,
        itemBuilder: (context, index) {
          final book = booksToShow[index];
          return PopularBookCard(book: book);
        },
      ),
    );
  }
}
