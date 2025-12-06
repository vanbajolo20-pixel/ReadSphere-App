
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/models/book.dart';
import 'package:myapp/providers/book_provider.dart';
import 'package:myapp/screens/book_details_screen.dart';
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/profile_screen.dart';
import 'package:myapp/screens/settings_screen.dart';
import 'package:myapp/screens/shelf_screen.dart';
import 'package:myapp/screens/signin_screen.dart';
import 'package:myapp/screens/signup_screen.dart';
import 'package:myapp/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BookProvider(),
      child: MaterialApp.router(
        title: 'ReadSphere',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          brightness: Brightness.dark,
        ),
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
      redirect: (context, state) async {
        final prefs = await SharedPreferences.getInstance();
        final isLoggedIn = prefs.getString('currentUser') != null;
        if (isLoggedIn) {
          return '/home';
        } else {
          return '/';
        }
      },
    ),
    GoRoute(
      path: '/signin',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/shelf',
      builder: (context, state) => const MyShelfScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/book_details',
      builder: (context, state) => BookDetailsScreen(book: state.extra as Book),
    ),
  ],
);
