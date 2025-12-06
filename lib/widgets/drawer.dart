
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/utils/app_gradients.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String _username = 'Guest';
  String _email = '';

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
            _username = user['username'];
            _email = user['email'];
          });
          break;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: appGradient,
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: const NetworkImage(
                    'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  ),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    // ignore: deprecated_member_use
                    Colors.black.withOpacity(0.5),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _username,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _email,
                      style: const TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.book, color: Color(0xFF009688)),
              title: const Text('My Shelf', style: TextStyle(color: Colors.white)),
              onTap: () {
                context.go('/shelf');
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Color(0xFF009688)),
              title: const Text('My Profile', style: TextStyle(color: Colors.white)),
              onTap: () {
                context.go('/profile');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Color(0xFF009688)),
              title: const Text('Settings', style: TextStyle(color: Colors.white)),
              onTap: () {
                context.go('/settings');
              },
            ),
          ],
        ),
      ),
    );
  }
}
